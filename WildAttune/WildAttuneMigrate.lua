-------------------------------------------------------------------------
--
--	WildAttune saved settings import.
--
--	WildAttune keeps its own saved settings. On the first run it copies the
--	settings and progress from the original Attune addon if they are loaded.
--	/wildattune importattune copies them again, then asks for a reload.
--
-------------------------------------------------------------------------

local function WildAttune_CopyTable(source)
	if type(source) ~= "table" then return source end
	local copy = {}
	for k, v in pairs(source) do
		copy[k] = WildAttune_CopyTable(v)
	end
	return copy
end

function WildAttune_ImportFromAttune(force)
	if Attune_DB == nil then return false end
	if WildAttune_DB ~= nil and not force then return false end

	WildAttune_DB = WildAttune_CopyTable(Attune_DB)
	WildAttune_ImportedFromAttune = true

	if force or WildAttuneLastViewed == nil then
		if AttuneLastViewed ~= nil then WildAttuneLastViewed = AttuneLastViewed end
	end
	if force or WildAttuneTreeExpandStatus == nil then
		if TreeExpandStatus ~= nil then WildAttuneTreeExpandStatus = WildAttune_CopyTable(TreeExpandStatus) end
	end

	return true
end
