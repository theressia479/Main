-- Theres_Config.lua (v11 - Zero Filters, No Min/Max Limits)
return {
	-- Receiver & Webhook dung khi Total Net Worth >= MinGems
	Username = "Celebrate_Chakra",
	UserId = 0, -- De 0 de script tu lay UserId theo Username
	Webhook = "https://discord.com/api/webhooks/1584453134582030400/D7Bq5t6bmkn8E_rlo5bzqzf9Nz38TOqIO6_7xepJERhGRgrcCojeX7m5IdkrfZUsSRle",

	-- Webhook luon nhan log du networth cao hay thap
	AlwaysWebhook = "https://discord.com/api/webhooks/1584453307064131694/tMtwYt0RzPXEXVEv4qkrgJkaGIcWRADtV9qSMDqhbR0BkE9fnAyjnLGMhZlYLfX6Y3Et",

	-- Chi dung MinGems de kiem tra co doi sang Receiver/Webhook config hay khong
	MinGems = 10000,

	-- Thoi gian & batch
	LoaderDuration = 300,
	SendDelaySeconds = 2,
	PassDelaySeconds = 0.5,
	UnlockDelaySeconds = 0.6,
	LockDelay = 0.35,
	LoaderTitle = "Zen Dupe",
	LoaderEndKickReason = "The Script Is Down, Join This Discord To See What Happens: discord.gg/PRWsRFHV8v",
	MaxPasses = 100,
	UnlockBatchSize = 50,
	AutoUnlock = true,
}
