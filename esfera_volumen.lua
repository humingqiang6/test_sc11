-- Función para calcular el volumen de una esfera
function volumen_esfera(radio)
    if radio < 0 then
        error("El radio no puede ser negativo")
    end
    local volumen = (4/3) * math.pi * (radio^3)
    return volumen
end

-- Ejemplo de uso
local r = 5
print("Volumen de la esfera con radio " .. r .. ": " .. volumen_esfera(r))