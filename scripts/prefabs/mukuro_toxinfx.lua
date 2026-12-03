--特效，参考朋也大佬的博客，在此表示感谢！！！
local ANIM_HEART_TEXTURE = resolvefilepath("images/fx/toxin.tex") -- 这里一定要用 resolvefilepath() 包装一下，否则会出现找不到贴图的错误
local REVEAL_SHADER = "shaders/vfx_particle_reveal.ksh" -- 系统里的一个shader，跟渲染有关

local COLOUR_ENVELOPE_NAME = "toxin_colourenvelope"
local SCALE_ENVELOPE_NAME = "toxin_scaleenvelope"
local GLOW_MAX_LIFETIME = 1		--生命周期（单位：秒）

local assets =
{
    Asset("IMAGE", ANIM_HEART_TEXTURE),
    Asset("SHADER", REVEAL_SHADER),
}

--------------------------------------------------------------------------

local function IntColour(r, g, b, a)
    return { r / 255, g / 255, b / 255, a / 255 }
end

local function InitEnvelope()

    -- 添加颜色变化
    EnvelopeManager:AddColourEnvelope(
        COLOUR_ENVELOPE_NAME,
        {
            { 0,    IntColour(44, 176, 34, 200) },
            { 0.19,  IntColour(44, 176, 34, 160) },
            { 0.35,  IntColour(44, 176, 34, 80) },
            { 0.51,  IntColour(44, 176, 34, 60) },
            { 0.75,  IntColour(44, 176, 34, 40) },
            { 1,    IntColour(44, 176, 34, 0) },
        }
    )

    local glow_max_scale = .3
    -- 添加位置变化和尺寸变化
    EnvelopeManager:AddVector2Envelope(
        SCALE_ENVELOPE_NAME,
        {
            { 0,    { glow_max_scale * 0.7, glow_max_scale * 0.7 } },
            { 0.55,  { glow_max_scale * 1.2, glow_max_scale * 1.2 } },
            { 1,    { glow_max_scale * 1.3, glow_max_scale * 1.3 } },
        }
    )

    InitEnvelope = nil
    IntColour = nil
end

--------------------------------------------------------------------------


-- 粒子触发器里第三个参数fn里调用的方法，展示粒子大小，方向，速度，生命周期等等信息
local function emit_glow_fn(effect, emitter_fn)
    local vx, vy, vz = 0.01 * UnitRand(), 0.08, 0.01 * UnitRand()
    local lifetime = GLOW_MAX_LIFETIME
    local px, py, pz = emitter_fn()

    px = px + math.random(-1, 1) * 0.25	-- 给x轴一个偏移量
    py = py + math.random() * 0.4		-- 给y轴一个偏移量
    pz = pz + math.random(-1, 1) * 0.25 -- 给z轴一个偏移量
    local uv_offset = math.random(0, 3) * 0.25
    effect:AddRotatingParticle(
        0,
        lifetime,           -- lifetime  生命周期
        px, py, pz,         -- position  位置
        vx, vy, vz,         -- velocity  速度
        0,--uv_offset,			-- angle	 角度
        0    -- angle velocity           角速度
    )
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    inst:AddTag("FX")

    inst.entity:SetPristine()

    --inst.persists = false

    --Dedicated server does not need to spawn local particle fx
    if TheNet:IsDedicated() then
        return inst
    elseif InitEnvelope ~= nil then
        InitEnvelope() -- 初始化颜色和形状变化的设置
    end

    -- 给prefab添加粒子特效
    local effect = inst.entity:AddVFXEffect()
    -- 初始化有几个触发器
    effect:InitEmitters(1)
    -- 渲染的资源，就是做的贴图与一个shader
    effect:SetRenderResources(0, ANIM_HEART_TEXTURE, REVEAL_SHADER)
    -- 最大粒子数
    effect:SetMaxNumParticles(0, 64)
    -- 循环状态开启
    effect:SetRotationStatus(0, true)
    -- 最大生命周期
    effect:SetMaxLifetime(0, GLOW_MAX_LIFETIME)
    -- 颜色变化
    effect:SetColourEnvelope(0, COLOUR_ENVELOPE_NAME)
    -- 形状变化
    effect:SetScaleEnvelope(0, SCALE_ENVELOPE_NAME)
    -- 粒子混合模式，在 constants.lua 里有定义
    effect:SetBlendMode(0, BLENDMODE.AlphaBlended)
    effect:EnableBloomPass(0, true)
	--粒子图层排序
    effect:SetSortOrder(0, 3)
	--粒子同图层时的先后关系
    effect:SetSortOffset(0, 4)
	--实体死亡，例子消失
    effect:SetKillOnEntityDeath(0, true)
	--粒子跟随模式
    effect:SetFollowEmitter(0, true)

    -----------------------------------------------------


    local tick_time = TheSim:GetTickTime()

    local glow_desired_pps = 3
    local glow_particles_per_tick = glow_desired_pps * tick_time
    local glow_num_particles_to_emit = 0

    local sphere_emitter = CreateSphereEmitter(.03)
    -- 添加粒子触发器，第三个参数是个fn，在 emitters.lua 里会被PostUpdate()重复调用
    EmitterManager:AddEmitter(inst, nil, function()
        while glow_num_particles_to_emit > 1 do
            emit_glow_fn(effect, sphere_emitter)
            glow_num_particles_to_emit = glow_num_particles_to_emit - 1
        end
        glow_num_particles_to_emit = glow_num_particles_to_emit + glow_particles_per_tick * math.random() * 3
    end)

    return inst
end

return Prefab("mukuro_toxinfx", fn, assets)