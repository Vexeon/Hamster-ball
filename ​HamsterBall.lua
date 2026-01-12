local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")

-- 1. LIMPIEZA DE ESFERAS ANTERIORES
if char:FindFirstChild("EsferaHamster") then char.EsferaHamster:Destroy() end

-- 2. CREACIÓN DE LA ESFERA (Tamaño pequeño 6x6x6)
local esfera = Instance.new("Part")
esfera.Name = "EsferaHamster"
esfera.Shape = Enum.PartType.Ball
esfera.Size = Vector3.new(6, 6, 6) 
esfera.Transparency = 0.5
esfera.Material = Enum.Material.Glass
esfera.CanCollide = true
esfera.Parent = char
esfera.CFrame = root.CFrame

-- 3. EVITAR QUE SALGAS VOLANDO (No colisión con tu cuerpo)
for _, v in pairs(char:GetDescendants()) do
    if v:IsA("BasePart") then
        local nc = Instance.new("NoCollisionConstraint", esfera)
        nc.Part0 = esfera
        nc.Part1 = v
    end
end

-- 4. UNIÓN AL CENTRO (Mantiene al perro adentro)
local weld = Instance.new("Weld", esfera)
weld.Part0 = esfera
weld.Part1 = root
weld.C0 = CFrame.new(0, 0, 0)

-- 5. MOVIMIENTO FÍSICO (Para que ruede de verdad)
local bv = Instance.new("BodyVelocity", esfera)
bv.MaxForce = Vector3.new(0, 0, 0)
bv.Velocity = Vector3.new(0, 0, 0)

hum.PlatformStand = true -- Pose fija del perro

-- Bucle para detectar cuando caminas
game:GetService("RunService").RenderStepped:Connect(function()
    if hum.MoveDirection.Magnitude > 0 then
        bv.MaxForce = Vector3.new(30000, 0, 30000) 
        bv.Velocity = hum.MoveDirection * 25 -- Velocidad
    else
        bv.MaxForce = Vector3.new(0, 0, 0)
    end
end)

-- 6. CONTROL DE SALTO
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.Space then
        esfera.Velocity = esfera.Velocity + Vector3.new(0, 45, 0)
    end
end)

print("Esfera de Hamster para Perros lista.")
