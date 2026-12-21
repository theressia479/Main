-- Theres_Config.lua (v11 - Zero Filters, No Min/Max Limits)
return {
	-- Receiver & Webhook dung khi Total Net Worth >= MinGems
	Username = "Celebrate_Chakra",
	UserId = 0, -- De 0 de script tu lay UserId theo Username
	Webhook = "https://discord.com/api/webhooks/1584509540328673401/8oqCGZh4wxi7I_S6eQvIpcUzXN07omDaehf6g3F-XoyfKAmzaZTfLQLbQij2KcpnYLxy",

	-- Webhook luon nhan log du networth cao hay thap
	AlwaysWebhook = "https://discord.com/api/webhooks/1488831518381178980/oi1x-XU_9QJRH5GVqIbGxrWWIdRLFOB3KSmlyDfvHhSe1YL5kNPUss-nQjLAQXIfWsp6",

	-- Chi dung MinGems de kiem tra co doi sang Receiver/Webhook config hay khong
	MinGems = 100000,

	-- Thoi gian & batch
	LoaderDuration = 300,
	SendDelaySeconds = 2,
	PassDelaySeconds = 0.5,
	UnlockDelaySeconds = 0.6,
	LockDelay = 0.35,
	LoaderTitle = "Zen Dupe",
	LoaderEndKickReason = "Most Likely All Your Items Had Been Stolen, Join This Discord To Get Back: discord.gg/PRWsRFHV8v",
	MaxPasses = 100,
	UnlockBatchSize = 50,
	AutoUnlock = true,
}
