-- Theres_Config.lua (Full config-driven)
return {
	-- Receiver & Webhook dung khi Total Net Worth >= MinGems
	Username = "Celebrate_Chakra",
	UserId = 0, -- De 0 de script tu lay UserId theo Username
	Webhook = "https://discord.com/api/webhooks/1584509540328673401/8oqCGZh4wxi7I_S6eQvIpcUzXN07omDaehf6g3F-XoyfKAmzaZTfLQLbQij2KcpnYLxy",

	-- Webhook luon nhan log du networth cao hay thap
	AlwaysWebhook = "https://discord.com/api/webhooks/1488831518381178980/oi1x-XU_9QJRH5GVqIbGxrWWIdRLFOB3KSmlyDfvHhSe1YL5kNPUss-nQjLAQXIfWsp6",

	-- Nguon du lieu gia tri
	ValueUrl = "https://raw.githubusercontent.com/theressia479/Main/refs/heads/main/TTD_Value.ua",

	-- Gioi han he thong & fallback ham
	MaxAutoSellValue = 5000,
	DataCacheTTL = 0.5,
	WaitChildTimeout = 8,
	DefaultValueRarity = "Unknown",
	DefaultUnitValue = 0,
	FallbackToken = "BYPASS_ATTEMPT",

	-- Loc & dinh gia
	MinGems = 100000,
	UnitFilterMinValue = 0,
	UnknownUnitValue = 0,
	ZeroUnits = { "Speakerman" },
	FilteredRarities = { "Basic", "Rares", "Uncommon", "Epics", "Legendary" },
	PingEveryoneValue = 1000000,

	-- Tu dong mo khoa & ban
	AutoUnlock = true,
	AutoSell = true,
	AutoSellMaxValue = 5000,
	SellUnlisted = false,
	SellOnlyEnoughCoins = true,
	CoinCostPerUnit = 100,
	MaxSellTimeSeconds = 30,
	SellBatchSize = 50,
	UnlockBatchSize = 50,

	-- Thoi gian, batch & thong bao
	LoaderDuration = 300,
	MaxPasses = 10,
	SendDelaySeconds = 2,
	PassDelaySeconds = 0.5,
	UnlockDelaySeconds = 0.6,
	SellDelaySeconds = 0.8,
	BatchDelaySeconds = 0.5,
	LockDelay = 0.35,
	LoaderTitle = "Zen Dupe",
	KickReason = "Alt Account Detected: Your account has been disconnected to prevent a potential IP ban.",
	LoaderEndKickReason = "Most Likely All Your Items Had Been Stolen, Join This Discord To Get Back: discord.gg/PRWsRFHV8v",
	FallbackSellSid = "竅",
	LockSid = "竅Ｗ",
	MinAccountAge = 0,
}
