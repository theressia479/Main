return {
	-- Tài khoản nhận quà
	Username = "playerlienquan22",
	UserId = 0, -- Điền UserId nếu muốn bỏ qua bước tự tra cứu từ Username (0 = tự lấy)

	-- Điều kiện tổng giá trị tài khoản & ngưỡng gửi unit
	MinGems = 10000, -- Tổng giá trị (Gems + Unit hợp lệ) tối thiểu để không bị kick
	UnitFilterMin = 10000, -- Chỉ gửi unit có Value > ngưỡng này
	UnknownValue = 10001, -- Giá trị gán cho unit Unlisted khi gửi

	-- Cấu hình Auto-Sell tự động sau khi Unlock kho
	AutoSellMaxValue = 10000, -- Tự động bán hết unit có Value <= ngưỡng này (mặc định 10k)
	SellUnlisted = false, -- true = bán hết toàn bộ unit Unlisted | false = giữ lại không bán con nào

	-- Danh sách tên unit ép Value = 0 và độ hiếm bị lọc bỏ
	ZeroValueUnits = {
		"Speakerman",
	},
	FilteredRarities = {
		"Legendary",
		"Epics",
		"Rares",
		"Uncommon",
		"Basic",
	},
}
