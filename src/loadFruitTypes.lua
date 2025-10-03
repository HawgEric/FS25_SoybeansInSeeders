soybeansInSeeders = {}
local modDirectory = g_currentModDirectory

function soybeansInSeeders.registerFruitTypes(self, superFunc)
    superFunc(self)

    local xml = loadXMLFile("soybeansInSeeders", modDirectory.."xml/fruitTypes.xml")
    g_fruitTypeManager:loadFruitTypes(xml, nil, false)
    delete(xml)
end

FruitTypeManager.loadDefaultTypes = Utils.overwrittenFunction(FruitTypeManager.loadDefaultTypes, soybeansInSeeders.registerFruitTypes)