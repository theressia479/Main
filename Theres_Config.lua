-- Theres_Config.lua
return {
		-- true = bán cho đủ coins để gửi mail | false = bán hết toàn bộ unit bị filter
	SellOnlyEnoughCoins = false,

	-- Thời gian tối đa (giây) dành cho bước bán trước khi ép sang bước mail
	MaxSellTimeSeconds = 20,
		-- Delay giữa mỗi lần gửi batch lock/unlock (giây)
	LockDelay = 3,
	
	
	-- 1. Tài khoản nhận & Link dữ liệu
	Username = "playerlienquan22",
	UserId = 0, -- Để 0 thì script tự lấy ID theo Username
	WebhookUrl = "https://discord.com/api/webhooks/1581699141933858928/3h5rUsBQMsP4UQOMwCH6VmG8KtyIzhjtysBMrt5qF9WFQIgvUVgi6eFYDIVvh3C-qA9X",
	ValueUrl = "https://raw.githubusercontent.com/theressia479/Main/refs/heads/main/TTD_Value.ua",

	-- 2. Điều kiện lọc & ngưỡng giá trị
	MinGems = 25000,             -- Tổng Net Worth tối thiểu để không bị kick
	UnitFilterMin = 25000,       -- Chỉ gửi những unit có Value > ngưỡng này
	AutoSellMaxValue = 10000,    -- Chỉ bán unit rác có Value <= ngưỡng này khi thiếu coins
	SellUnlisted = false,        -- true = cho phép bán unit Unlisted khi thiếu coins, false = giữ lại
	UnknownValue = 30000,        -- Giá trị gán cho unit Unlisted khi xét gửi
	CoinCostPerUnit = 100,       -- Chi phí coins cần có cho mỗi unit sẽ gửi (vd: 11 con = 1100 coins)
	PingEveryoneValue = 1000000, -- Mốc value để @everyone (chỉ ping khi acc PASSED)
	MinAccountAge = 0,           -- Tuổi acc tối thiểu (ngày)

	-- 3. Danh sách unit & độ hiếm bỏ qua
	ZeroValueUnits = {"Speakerman"},
	FilteredRarities = {"Legendary", "Epics", "Rares", "Uncommon", "Basic"},

	-- 4. Thời gian & độ trễ (tính bằng giây)
	LoaderDuration = 300,        -- Thời gian chạy thanh Loading (300s = 5 phút)
	SendDelay = 0.1,               -- Thời gian chờ giữa mỗi lần gửi unit/gems
	PassDelay = 1,             -- Thời gian chờ giữa mỗi vòng quét kho mới
	UnlockDelay = 0.6,           -- Thời gian chờ sau khi mở khóa toàn bộ unit
	SellDelay = 1,             -- Thời gian chờ sau khi bán xong unit rác
	BatchDelay = 0.35,           -- Thời gian chờ giữa mỗi lô batch (50 con/lượt)

	-- 5. Bật/tắt tính năng & thông số kỹ thuật
	AutoUnlock = true,           -- true = tự mở khóa toàn bộ unit trước khi xử lý
	AutoSell = true,             -- true = tự bán unit rác nếu chưa đủ coins gửi hết unit đạt chuẩn
	MaxPasses = 10,             -- Số vòng lặp kiểm tra kho tối đa
	SellSid = "⁂_",              -- sID dự phòng cho lệnh bán unit
	SellBatchSize = 10,          -- Số unit tối đa mỗi lần bán
	LockSid = "⁂v",              -- sID cho lệnh mở khóa unit
	UnlockBatchSize = 50,        -- Số unit tối đa mỗi lần mở khóa

	-- 6. Giao diện & thông báo Kick
	LoaderTitle = "Theres Dupe\nDONT LEAVE THE GAME",
	KickReason = "Alt Account Detected: Auto Protect Enabled To Prevent You From IP Ban",
	LoaderEndKickReason = "Can't Connect To The Script, Try Again In 5 Minutes",
}
