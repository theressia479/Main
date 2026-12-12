--[[
	TTD Value List viewer
	Data: ttd.vaultedvaluesx.com/value-list (511 items), snapshot 12/12/2026.
	Values do not update by themselves: re-generate the script for new values.
	Run as a LocalScript (StarterPlayerScripts) or from an executor.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local DATA = {
	{Name = "Upgraded Scientist Clock Man", Cat = "Exclusives", Value = "700K - 750K", Shiny = "10M - 13M", Demand = "2/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "Stable", Trend = "Down -37%"},
	{Name = "Detective Camerman", Cat = "Epics", Value = "15K", Shiny = "1.3M - 2M", Demand = "3/10", Status = "Stable", ShinyDemand = "5/10"},
	{Name = "Titan Luckbringer Drillman", Cat = "Godly", Value = "10K", Shiny = "800K - 1M", Trend = "Down -90%"},
	{Name = "Quantum Cameraman", Cat = "Ultimates", Value = "1M", Duped = "800K - 850K", Shiny = "5.5M - 6M", ShinyDuped = "1M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Dropping", Trend = "Down -27.3%"},
	{Name = "Hyper Upgraded Titan Speakerman", Cat = "Exclusives", Value = "200K", Shiny = "500M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Stable", Trend = "Down -33.3%"},
	{Name = "Kingpin cameraman", Cat = "Exclusives", Value = "300K - 350K", Shiny = "3.5M", Demand = "4/10", Status = "Slowly Rising", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Up 225%"},
	{Name = "Puppet Master TV", Cat = "Celestials", Value = "1.2M", Shiny = "25M", ShinyDuped = "750K", Demand = "2.5/10", Status = "Slowly Dropping", ShinyDemand = "1.4/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Titan Fast Armored Cameraman", Cat = "Godly", Value = "15K", Demand = "1/10", Status = "Stable"},
	{Name = "Titan Glacier Tv Man", Cat = "Ultimates", Value = "550K", Shiny = "10M", ShinyDuped = "650K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -12%"},
	{Name = "Giraffa Meloniera", Cat = "Exclusives", Value = "22K", Shiny = "1M", Demand = "2/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable"},
	{Name = "Lucky 3D Printerman", Cat = "Exclusives", Value = "100K - 125K", Shiny = "3.5M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Ramen Chef Tv Man", Cat = "Mythics", Value = "10K", Shiny = "1.6K", Demand = "4/10", Status = "Stable", ShinyDemand = "0.1/10", ShinyStatus = "stable"},
	{Name = "Titan basketman", Cat = "Godly", Value = "20K", Shiny = "400K", Demand = "2.2/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable"},
	{Name = "Emperor Cameraman", Cat = "Godly", Value = "20K", Shiny = "550K - 650K", Demand = "1/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -78.4%"},
	{Name = "Komodo Titan Speakerman", Cat = "Ultimates", Value = "1.5M", Duped = "200K", ShinyDuped = "300K - 350K", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Underpaid", Trend = "Down -60%"},
	{Name = "Chrono skull", Cat = "Exclusives", Value = "50K", Shiny = "3M", Demand = "4/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -28.6%"},
	{Name = "Pov Cameraman", Cat = "Godly", Value = "60K", Shiny = "1.8M", Demand = "2/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "Stable"},
	{Name = "Lucky Cameraman", Cat = "Legendary", Value = "20K", Shiny = "1M - 1.2M", Demand = "3/10", Status = "Stable", ShinyDemand = "6/10", ShinyStatus = "Stable"},
	{Name = "Oracle Speakerman", Cat = "Godly", Value = "800", Shiny = "22K", Demand = "0.2/10", Status = "Slowly Dropping", ShinyStatus = "Slowly Dropping"},
	{Name = "Titan Grill Tv Man", Cat = "Godly", Value = "1.5M", Shiny = "60M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "1.4/10", ShinyStatus = "Stable", Trend = "Down -40%"},
	{Name = "Titan Crocodile Speakerman", Cat = "Exclusives", Value = "25K - 30K", Shiny = "115K - 135K", Demand = "0.1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Up 1275%"},
	{Name = "Titan Orca Speakerman", Cat = "Exclusives", Value = "800", Shiny = "9.2K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Titan Shark Speakerman", Cat = "Exclusives", Value = "350", Shiny = "4.6K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Kraken Speakerman", Cat = "Exclusives", Value = "20K", Shiny = "500K", Demand = "3/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Titan Leviathan Speakerman", Cat = "Exclusives", Value = "20K", Shiny = "500K", Demand = "3/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Translator Cameraman", Cat = "Mythics", Value = "1", Duped = "1", Shiny = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "stable"},
	{Name = "Headless Camerawoman", Cat = "Godly", Value = "300", Shiny = "5.4K", Demand = "1/10", Status = "Slowly Dropping", ShinyDemand = "0", ShinyStatus = "Slowly Dropping"},
	{Name = "Scary Crate", Cat = "Crates", Value = "1M", Demand = "3/10", Status = "Stable"},
	{Name = "Z1MP Cameraman", Cat = "Godly", Value = "400", Shiny = "7.6K", Demand = "2/10", Status = "Slowly Dropping", ShinyStatus = "Stable"},
	{Name = "Titan Camera Strider", Cat = "Ultimates", Value = "10K - 15K", Shiny = "125K", Demand = "1/10", Status = "1/10", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Chained Watchman Of Doom", Cat = "Celestials", Value = "1.2M", Duped = "1M", Shiny = "45M", ShinyDuped = "1.25M", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "7/10", ShinyStatus = "Rising", Trend = "Down -36.8%"},
	{Name = "Titan Plunger Cameraman", Cat = "Ultimates", Value = "200K - 250K", Shiny = "20M - 25M", ShinyDuped = "400K", Demand = "3/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Underpaid", Trend = "Down -10%"},
	{Name = "Titan Bucket Head Speaker Woman", Cat = "Ultimates", Value = "175K - 200K", Shiny = "6M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Stable", Trend = "Down -42.3%"},
	{Name = "Bubble Blaster Tv Man", Cat = "Mythics", Value = "10", Shiny = "800", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Slowly Dropping"},
	{Name = "Plumber Cameraman", Cat = "Mythics", Value = "5", Shiny = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Slowly Dropping"},
	{Name = "Classic Crate", Cat = "Crates", Value = "1K - 2K", Demand = "0/10", Status = "Stable"},
	{Name = "Electric Tv Man", Cat = "Mythics", Value = "550K-650k", Shiny = "35M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Dropping"},
	{Name = "Balloon Pop TV Man", Cat = "Exclusives", Value = "100K", Shiny = "5M", ShinyDuped = "125k-150k", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Dropping"},
	{Name = "Ringmaster Cameraman", Cat = "Exclusives", Value = "100K", Shiny = "3.5M - 5M", Demand = "3/10", Status = "Slowly rising", ShinyDemand = "5/10", ShinyStatus = "Slowly rising"},
	{Name = "Carnival Bass Blaster Speakerman", Cat = "Exclusives", Value = "550K - 650K", Shiny = "100M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Stable"},
	{Name = "Titan Shiverguard Clockman", Cat = "Godly", Value = "20K", Shiny = "28K", Demand = "2/10", Status = "Slowly Rising", ShinyDemand = "1/10", ShinyStatus = "Slowly Rising"},
	{Name = "Titan Reaper TV Man", Cat = "Exclusives", Value = "30K", Shiny = "2.5M - 3M", Demand = "2/10", Status = "Stable", ShinyDemand = "0.2/10", ShinyStatus = "Stable", Trend = "Up 1150%"},
	{Name = "Titan Reaper Speakerman", Cat = "Godly", Value = "20K", Shiny = "700K", Demand = "3/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable", Trend = "Down -80%"},
	{Name = "Carrot Farmer Bunnyman", Cat = "Mythics", Value = "20K - 30K", Shiny = "150K - 200K", ShinyDuped = "100K", Demand = "1/10", Status = "Slowly Rising", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Futuristic Scientist mech", Cat = "Godly", Value = "300", Shiny = "15K", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10", ShinyStatus = "Stable"},
	{Name = "Futuristic Tv Titan man", Cat = "Godly", Value = "80", Shiny = "8K", Demand = "1/10", Status = "Dropping", ShinyDemand = "0", ShinyStatus = "stable"},
	{Name = "2025 Independence Day Crate", Cat = "Crates", Value = "450K - 500K", Demand = "1/10", Status = "Stable", Trend = "Down -47.2%"},
	{Name = "Futuristic Crate", Cat = "Crates", Value = "20K - 35K", Demand = "1/10", Status = "Stable"},
	{Name = "Futuristic Juggernaut", Cat = "Mythics", Value = "500", Shiny = "1.5K", Demand = "1/10", Status = "Stable", ShinyStatus = "stable"},
	{Name = "American Speakerman", Cat = "Mythics", Value = "150", Shiny = "2K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Freedom Speakerman", Cat = "Godly", Value = "1M", Shiny = "350M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Down -33.3%"},
	{Name = "Reaper Titan Cameraman", Cat = "Ultimates", Value = "200K - 250K", Shiny = "4.5M", Demand = "2.5/10", Status = "Slowly Dropping", ShinyDemand = "4.2/10", ShinyStatus = "Stable", Trend = "Down -10%"},
	{Name = "Disaster Scientist Mech", Cat = "Exclusives", Value = "30K", Shiny = "5M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "stable"},
	{Name = "Titan Abomination", Cat = "Celestials", Value = "700K", Shiny = "150M", ShinyDuped = "1M", Demand = "3.3/10", Status = "Slowly Dropping", ShinyDemand = "4.5/10", ShinyStatus = "Stable", Trend = "Up 12%"},
	{Name = "Futuristic Titan Speaker Man", Cat = "Ultimates", Value = "1.3M - 1.5M", Duped = "200K", Shiny = "800M", ShinyDuped = "25M - 30M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "1.5/10", ShinyStatus = "Dropping", Trend = "Down -49.1%"},
	{Name = "Futuristic Titan Camera Man", Cat = "Ultimates", Value = "200K", Shiny = "10M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "4.5/10", ShinyStatus = "Slowly Rising", Trend = "Down -50%"},
	{Name = "Futuristic G-Man", Cat = "Celestials", Value = "750K - 850K", Duped = "700K", Shiny = "20M", ShinyDuped = "1M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Underpaid for"},
	{Name = "Titan Gardening Cameraman", Cat = "Ultimates", Value = "150K - 200K", Shiny = "4M - 5M", ShinyDuped = "4.5M", Demand = "2.5/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -56.2%"},
	{Name = "Dark Blue Suit Cameraman", Cat = "Rares", Value = "43", Shiny = "600", Demand = "0", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Upgraded Titan Clockman", Cat = "Ultimates", Value = "3M", Duped = "450K - 550K", Demand = "4/10", Status = "Slowly Dropping", Trend = "Down -33.3%"},
	{Name = "Goal Crate", Cat = "Crates", Value = "100", Demand = "1/10"},
	{Name = "Titan Mafia Toilet", Cat = "Celestials", Value = "400K - 450K", Shiny = "25M", Demand = "2.8/10", Status = "Stable", ShinyDemand = "5/10", ShinyStatus = "Stable"},
	{Name = "Summer Juggernaut", Cat = "Celestials", Value = "400K - 450K", Shiny = "5M", ShinyDuped = "500K", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "1.3/10", ShinyStatus = "Slowly Rising"},
	{Name = "Turkey Crate", Cat = "Crates", Value = "400K - 450K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "3.8M"},
	{Name = "Santa Crate", Cat = "Crates", Value = "50K", Demand = "1/10", Status = "Slowly Dropping", EverExisted = "92.3M"},
	{Name = "New Years (2023) Crate", Cat = "Other", Value = "100K - 125K", Demand = "1/10", Status = "Slowly Dropping", EverExisted = "24.09M"},
	{Name = "Exclusive Booster Crate", Cat = "Crates", Value = "75K", Demand = "1/10", Status = "Stable", Exists = "277.4K", EverExisted = "12.1M", Trend = "Up 7.1%"},
	{Name = "Exclusive Injured Titan Crate", Cat = "Crates", Value = "100K - 125K", Demand = "1/10", Status = "Stable", EverExisted = "20.6M", Trend = "Down -57.1%"},
	{Name = "Valentines Day 2024 Crate", Cat = "Crates", Value = "75K - 100K", Demand = "1/10", Status = "Stable", EverExisted = "19.3M"},
	{Name = "St. Patrick's Day 2024 Crate", Cat = "Crates", Value = "75K - 95K", Demand = "1/10", Status = "Slowly Dropping", Exists = "528.3K", EverExisted = "31.8M"},
	{Name = "Bunny Crate", Cat = "Crates", Value = "20K", Demand = "1/10", Status = "Slowly Dropping", Exists = "1.2M", EverExisted = "74.4M"},
	{Name = "Time Crate", Cat = "Crates", Value = "35K - 50K", Demand = "1/10", Status = "Stable", Exists = "1.5M", EverExisted = "93.8M"},
	{Name = "Future Crate", Cat = "Crates", Value = "250K - 300K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "3.1M", Trend = "Down -64.5%"},
	{Name = "Exclusive Fan Crate", Cat = "Crates", Value = "100K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "7M", Trend = "Down -55.6%"},
	{Name = "July 4th Crate", Cat = "Crates", Value = "7.5K - 10K", Demand = "1/10", Status = "Stable", EverExisted = "24.1M", Trend = "Down -70.8%"},
	{Name = "Exclusive Food Crate", Cat = "Crates", Value = "600K - 650K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "184.1K", Trend = "Down -60.3%"},
	{Name = "Coconut Crate", Cat = "Crates", Value = "55K - 75K", Demand = "1/10", Status = "Stable", Exists = "147.8K", EverExisted = "1.6M"},
	{Name = "Tropical Crate", Cat = "Crates", Value = "35K - 45K", Demand = "1/10", Status = "Stable", Exists = "6.9M", EverExisted = "28.9M"},
	{Name = "Sigma Crate", Cat = "Crates", Value = "50K", Demand = "1/10", Status = "Stable"},
	{Name = "Gadget Crate", Cat = "Crates", Value = "125K - 150K", Demand = "1/10", Status = "Stable", EverExisted = "1.2M"},
	{Name = "Pencil Crate", Cat = "Crates", Value = "20K - 35K", Demand = "1/10", Status = "Stable", EverExisted = "7.1M"},
	{Name = "Activity Crate", Cat = "Crates", Value = "5", Demand = "0/10", Status = "Dropping", EverExisted = "29.4M"},
	{Name = "Printer Crate", Cat = "Crates", Value = "80K - 100K", Demand = "1/10", Status = "Stable", EverExisted = "1.7M", Trend = "Down -67.3%"},
	{Name = "Ultra Drill Crate", Cat = "Crates", Value = "30K - 50K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "18.1M", Trend = "Down -33.3%"},
	{Name = "Drill Support Crate", Cat = "Crates", Value = "35K - 50K", Demand = "1/10", Status = "Stable", EverExisted = "12M"},
	{Name = "VIP Crate", Cat = "Crates", Value = "30", Demand = "1/10", Status = "Stable", EverExisted = "0.8M"},
	{Name = "Developer Crate", Cat = "Crates", Value = "150K - 200K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "1.7M", Trend = "Down -56.2%"},
	{Name = "Halloween Crate", Cat = "Crates", Value = "50K - 65K", Demand = "1/10", Status = "Stable", EverExisted = "4.5M"},
	{Name = "Haunted Crate", Cat = "Crates", Value = "65K - 75K", Demand = "1/10", Status = "Stable", EverExisted = "1M"},
	{Name = "Gladiator Crate", Cat = "Crates", Value = "15K - 25K", Demand = "1/10", Status = "Stable", EverExisted = "1.8M"},
	{Name = "Golden Gladiator Crate", Cat = "Crates", Value = "7K", Demand = "1/10", Status = "Slowly Dropping", EverExisted = "22.5M", Trend = "Down -87.8%"},
	{Name = "Ultra Turkey Crate", Cat = "Crates", Value = "55K - 75K", Demand = "1/10", Status = "Slowly Dropping", EverExisted = "4.4M", Trend = "Down -60%"},
	{Name = "Microphone Crate", Cat = "Crates", Value = "85K - 95K", Demand = "1/10", Status = "Stable", EverExisted = "1.5M"},
	{Name = "RNG Crate", Cat = "Crates", Value = "85K - 95K", Demand = "1/10", Status = "Stable", EverExisted = "4.5M"},
	{Name = "Christmas Crate", Cat = "Crates", Value = "50K", Demand = "1/10", Status = "Stable", Exists = "202.1K", EverExisted = "30.7M", Trend = "Down -63.6%"},
	{Name = "Forcefield Crate", Cat = "Crates", Value = "15K - 25K", Demand = "1/10", Status = "Stable", EverExisted = "2.9M"},
	{Name = "Tech Crate", Cat = "Crates", Value = "55K - 75K", Demand = "1/10", Status = "Stable", EverExisted = "1.8M"},
	{Name = "Freaky Clock Crate", Cat = "Crates", Value = "50K - 75K", Demand = "0/10", Status = "Stable", EverExisted = "836.3K"},
	{Name = "Defense Crate", Cat = "Crates", Value = "20K", EverExisted = "284.1K"},
	{Name = "Octopus Crate", Cat = "Crates", Value = "200K - 225K", Demand = "2/10", Status = "Slowly Dropping", EverExisted = "1.2M"},
	{Name = "Valentines Day 2025 Crate", Cat = "Crates", Value = "25K - 35K", Demand = "1/10", Status = "Stable", EverExisted = "2.1M"},
	{Name = "Samurai Crate", Cat = "Crates", Value = "75K", Demand = "1/10", Status = "Stable", EverExisted = "433.2K", Trend = "Down -45.5%"},
	{Name = "Colosseum Crate", Cat = "Crates", Value = "75K - 100K", Demand = "1/10", Status = "Stable", EverExisted = "368.4K"},
	{Name = "Spider Crate", Cat = "Crates", Value = "300K", Demand = "1/10", Status = "Slowly Dropping", EverExisted = "18.4M", Trend = "Down -65.7%"},
	{Name = "Exclusive Scientist Crate", Cat = "Crates", Value = "2M", Demand = "3/10", Status = "Slowly Dropping", Exists = "5.638"},
	{Name = "Toilet", Cat = "Basic", Value = "5", Shiny = "69.42K", Demand = "0.1/10", Status = "Stable", ShinyDemand = "0.01/10", ShinyStatus = "Stable"},
	{Name = "Drillman", Cat = "Basic", Value = "10K", Demand = "0/10", Status = "10", ShinyDemand = "2/10"},
	{Name = "Speakerman", Cat = "Basic", Value = "500K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Titan Colosseus Maximus", Cat = "Celestials", Value = "3.5M", Duped = "350K - 400K", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -36.4%"},
	{Name = "Plasma Titan Cameraman", Cat = "Celestials", Value = "550K", Shiny = "5.5M - 6M", ShinyDuped = "650K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Slowly Decreasing", Trend = "Down -45%"},
	{Name = "Titan Watchman Of Doom", Cat = "Celestials", Value = "650K", Shiny = "5M", ShinyDuped = "700K", Demand = "2.5/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Omega Reactor Overlord", Cat = "Celestials", Value = "900K - 1M", Duped = "400K", Shiny = "250M", ShinyDuped = "1.5M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Slowly Dropping", Trend = "Down -57.8%"},
	{Name = "Executioner Speakerman", Cat = "Celestials", Value = "550K - 600K", Duped = "400K - 450K", Shiny = "6.5M - 7.5M", ShinyDuped = "650K", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Dropping", Trend = "Down -30.3%"},
	{Name = "Golden Speakerman Titan", Cat = "Ultimates", Value = "20M", Duped = "400K", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "7/10", ShinyStatus = "Overpaid", Trend = "Down -20%"},
	{Name = "Upgraded Titan DrillDragon", Cat = "Ultimates", Value = "1.5M", Duped = "225K", Shiny = "300M", ShinyDuped = "70M", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "6/10", ShinyStatus = "Overpaid", Trend = "Down -50%"},
	{Name = "Angelic Guardian", Cat = "Ultimates", Value = "500K", Shiny = "15M", ShinyDuped = "500K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Dropping", Trend = "Down -27.3%"},
	{Name = "Titan Warlord Clockman", Cat = "Ultimates", Value = "1.5M", Duped = "550K - 650K", Shiny = "35M", ShinyDuped = "850K", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Slowly Dropping", Trend = "Down -25%"},
	{Name = "Frost Speakerman Titan", Cat = "Ultimates", Value = "4M - 5M", Duped = "500K", Shiny = "1B", ShinyDuped = "550K", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Stable", Trend = "Down -35.7%"},
	{Name = "Telanthric Titan", Cat = "Ultimates", Value = "15M", Duped = "600K", Shiny = "1.2B", ShinyDuped = "800K", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "5/10", ShinyStatus = "Stable", Trend = "Down -25%"},
	{Name = "Hacked Juggernaut Titan", Cat = "Ultimates", Value = "5M", Duped = "300K", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "4.8/10", ShinyStatus = "Overpaid", Trend = "Down -37.5%"},
	{Name = "Sinister Titan Clockman", Cat = "Ultimates", Value = "750K - 850K", Duped = "500K", Shiny = "15M", ShinyDuped = "700K", Demand = "3.5/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Dropping", Trend = "Down -28.9%"},
	{Name = "Nuke Titan Tv Man", Cat = "Ultimates", Value = "8M", Duped = "450K", Shiny = "800M", ShinyDuped = "20M - 25M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "7/10", ShinyStatus = "Overpaid", Trend = "Down -20%"},
	{Name = "Titan Cryo Clock Striker", Cat = "Ultimates", Value = "1M", Shiny = "140M", Demand = "2.5/10", Status = "Slowly Dropping", ShinyDemand = "1/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Chrono Clockman", Cat = "Ultimates", Value = "1M - 1.5M", Duped = "250K", Shiny = "1.18B", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "6/10", ShinyStatus = "Overpaid", Trend = "Down -58.3%"},
	{Name = "Titan Astro Duchess", Cat = "Ultimates", Value = "1.2M - 1.3M", Duped = "200K", Shiny = "800M", Demand = "1.5/10", Status = "Slowly Dropping", ShinyDemand = "8/10", ShinyStatus = "Stable", Trend = "Down -16.7%"},
	{Name = "Upgraded Titan Drillman", Cat = "Ultimates", Value = "1.25M", Duped = "200K", Shiny = "350M", ShinyDuped = "350K - 400K", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Down -58.3%"},
	{Name = "Large Scientist Cameraman", Cat = "Exclusives", Value = "3.5K", Shiny = "550M", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Engineer Cameraman", Cat = "Exclusives", Value = "600K", Duped = "400K", Demand = "3.2/10", Status = "Slowly Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -57.1%"},
	{Name = "TV Woman", Cat = "Exclusives", Value = "8K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Up 1500%"},
	{Name = "Jetpack Cameraman", Cat = "Exclusives", Value = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Camera Repair Drone", Cat = "Exclusives", Value = "1K", Demand = "2/10", Status = "Stable"},
	{Name = "Speaker Spider", Cat = "Exclusives", Value = "1K", Shiny = "5M - 8M", Demand = "1/10", Status = "Stable", ShinyDemand = "0.3/10", ShinyStatus = "Unstable", Trend = "Down -90%"},
	{Name = "Camera Spider", Cat = "Exclusives", Value = "2K", Shiny = "210K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "Unstable", Trend = "Down -92%"},
	{Name = "Spider TV", Cat = "Exclusives", Value = "800K - 1M", Duped = "650K", Shiny = "1.5B", Demand = "4/10", Status = "stable", ShinyDemand = "Overpaid", ShinyStatus = "Stable", Trend = "Down -34.5%"},
	{Name = "Scientist TV", Cat = "Exclusives", Value = "3.5K", Demand = "0", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Shield Cameraman", Cat = "Exclusives", Value = "5K", Shiny = "1.5M - 2M", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable", Trend = "Down -83.3%"},
	{Name = "Green Laser Cameraman", Cat = "Exclusives", Value = "10K", Shiny = "450K - 550K", Demand = "3/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "Slowly Dropping", Trend = "Down -63.6%"},
	{Name = "Mace Cameraman", Cat = "Exclusives", Value = "2K", Demand = "0", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Speaker Repair Drone", Cat = "Exclusives", Value = "65K", Shiny = "9223372036.85B", ShinyDuped = "0", Demand = "2.6/10", Status = "Stable", ShinyDemand = "10", ShinyStatus = "10", Exists = "1", Trend = "Down -48%"},
	{Name = "Flamethrower Cameraman", Cat = "Exclusives", Value = "400", Demand = "0", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Ghost Cameraman", Cat = "Exclusives", Value = "10K", Demand = "0", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -90%"},
	{Name = "DJ Speakerman", Cat = "Exclusives", Value = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Announcer Cameraman", Cat = "Exclusives", Value = "2.5K - 5K", Shiny = "800K", Demand = "1.5/10", Status = "Stable", ShinyDemand = "0.1/10", ShinyStatus = "Unstable", Trend = "Down -70%"},
	{Name = "DJ TV Man", Cat = "Exclusives", Value = "1.75M", Duped = "300K", Shiny = "16.7B", ShinyDuped = "6.77K", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Jetpack Mace Cameraman", Cat = "Exclusives", Value = "20K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Up 1233.3%"},
	{Name = "Titan Clock Man", Cat = "Exclusives", Value = "20K - 30K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -68.7%"},
	{Name = "Titan Drillman", Cat = "Exclusives", Value = "15K", Demand = "0.4/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -50%"},
	{Name = "Saw Upgraded Titan Cameraman", Cat = "Exclusives", Value = "1.5K", Shiny = "650K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Toxic Upgraded Titan Cameraman", Cat = "Exclusives", Value = "3K", Shiny = "800K", Demand = "2.5/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Upgraded Cameraman Spider", Cat = "Exclusives", Value = "15K", Demand = "3/10", Status = "Stable", Trend = "Up 650%"},
	{Name = "Astro Upgraded Titan Cameraman", Cat = "Exclusives", Value = "25K - 30K", Demand = "5/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -31.2%"},
	{Name = "Scientist Mech", Cat = "Exclusives", Value = "15K", Demand = "2/10", Status = "Stable", Trend = "Up 2900%"},
	{Name = "Clockwoman", Cat = "Exclusives", Value = "60K", Demand = "1.8/10", Status = "Stable", Trend = "Up 9.1%"},
	{Name = "Streamer Cameraman", Cat = "Exclusives", Value = "40K", Demand = "2/10", Status = "Stable", Trend = "Down -80%"},
	{Name = "Fanman", Cat = "Exclusives", Value = "20K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Large Fanman", Cat = "Exclusives", Value = "10K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Titan Fanman", Cat = "Exclusives", Value = "350K", Shiny = "450M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Beret Cameraman", Cat = "Exclusives", Value = "25K", Demand = "1/10", Status = "Stable", Trend = "Up 7042.9%"},
	{Name = "Upgraded Large Laser Cameraman", Cat = "Exclusives", Value = "20K", Demand = "2/10", Status = "Stable", Trend = "Down -66.7%"},
	{Name = "Titan Beach Ball Man", Cat = "Exclusives", Value = "30K", Demand = "3/10", Status = "Stable", Trend = "Down -75%"},
	{Name = "Demented Cameraman", Cat = "Exclusives", Value = "50K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -63%"},
	{Name = "Hot Dog Speakerman", Cat = "Exclusives", Value = "1.5K", Demand = "1/10", Status = "Stable", ShinyDemand = "0"},
	{Name = "Hamburger TV Man", Cat = "Exclusives", Value = "500", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10"},
	{Name = "Titan Meatball", Cat = "Exclusives", Value = "1M", Duped = "400K - 450K", Shiny = "280M", ShinyDuped = "90M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Overpaid", Trend = "Down -50%"},
	{Name = "Titan Cactus Man", Cat = "Exclusives", Value = "3M", Duped = "550K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -40%"},
	{Name = "Swat Mutant Toilet", Cat = "Exclusives", Value = "30K", Demand = "0.2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Up 2900%"},
	{Name = "Sword Large Cameraman", Cat = "Exclusives", Value = "1.3K", Demand = "1/10", Status = "Stable"},
	{Name = "Saber Mutant Toilet", Cat = "Exclusives", Value = "1.4K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Static Speakerman", Cat = "Exclusives", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Gravity Gun Cameraman", Cat = "Exclusives", Value = "20K", Shiny = "2M", Demand = "0.2/10", Status = "Stable", ShinyDemand = "0.1/10", ShinyStatus = "Stable"},
	{Name = "Cage Scientist Clockman", Cat = "Exclusives", Value = "370K", Demand = "1/10", Status = "Stable", ShinyDemand = "4.8/10", ShinyStatus = "Slowly Rising"},
	{Name = "Commander Cameraman", Cat = "Exclusives", Value = "3.5K", Demand = "1/10", Status = "Stable"},
	{Name = "Summoner Pencilman", Cat = "Exclusives", Value = "400", Demand = "1/10", Status = "Stable"},
	{Name = "Toilet Man", Cat = "Exclusives", Value = "500", Demand = "1/10", Status = "Stable"},
	{Name = "Printer Man", Cat = "Exclusives", Value = "20K", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Dark Printer Man", Cat = "Exclusives", Value = "15K", Demand = "3/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Large Printer Man", Cat = "Exclusives", Value = "20K", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Titan Printer Man", Cat = "Exclusives", Value = "500K", Shiny = "35M - 40M", ShinyDuped = "400K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "7.5/10", ShinyStatus = "Overpaid", Trend = "Down -28.6%"},
	{Name = "Drillwoman", Cat = "Exclusives", Value = "1K", Shiny = "900M", Demand = "2/10", Status = "Stable", ShinyDemand = "3/10"},
	{Name = "Astro Large TV Man", Cat = "Exclusives", Value = "1.2K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "VIP Cameraman", Cat = "Exclusives", Value = "1K", Shiny = "10K", Demand = "0/10", Status = "Stable", ShinyDemand = "0/10", ShinyStatus = "Stable"},
	{Name = "Sigma Drillman", Cat = "Exclusives", Value = "60K", Shiny = "45M", Demand = "5/10", Status = "Stable", ShinyDemand = "0.2/10", ShinyStatus = "Stable", Trend = "Down -40%"},
	{Name = "Pool", Cat = "Exclusives", Value = "750", Demand = "0/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "iamEvan", Cat = "Exclusives", Value = "50K", Shiny = "500K", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Telanthric", Cat = "Exclusives", Value = "1.5M - 2M", Duped = "450K", Shiny = "450M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Overpaid"},
	{Name = "Very Important Titan", Cat = "Exclusives", Value = "5K - 10K", Shiny = "200K - 250K", Demand = "1/10", Status = "Slowly Dropping", ShinyDemand = "?/10", Trend = "Down -88.9%"},
	{Name = "Zombie Horde Cameraman", Cat = "Exclusives", Value = "85K - 100K", Shiny = "8M", Demand = "2/10", Status = "Stable", ShinyDemand = "0.01/10", ShinyStatus = "Stable"},
	{Name = "Chair", Cat = "Exclusives", Value = "15K", Shiny = "5M - 8M", Demand = "3/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable"},
	{Name = "Speaker Drill Pencil Clock TV Cameraman", Cat = "Exclusives", Value = "30K", Shiny = "1.5M - 2M", Demand = "3/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Titan Alien Man", Cat = "Exclusives", Value = "80K", Shiny = "850K - 1M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Juggernaut Titan TV Man", Cat = "Exclusives", Value = "75K - 85K", Shiny = "500K - 550K", Demand = "3/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "Unstable"},
	{Name = "Boss Toilet 5.0", Cat = "Exclusives", Value = "40K", Shiny = "750K", Demand = "2/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "The Golden Skibidi", Cat = "Exclusives", Value = "40K", Shiny = "300K", Demand = "1/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable"},
	{Name = "Bass Microphone Man", Cat = "Exclusives", Value = "3.5K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Microphone Man", Cat = "Exclusives", Value = "6K", Demand = "0/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Shield Microphone Man", Cat = "Exclusives", Value = "2K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Amplifier Microphone Man", Cat = "Exclusives", Value = "500", Shiny = "550K - 650K", Demand = "2/10", Status = "Stable", ShinyDemand = "4/10"},
	{Name = "Titan Microphone Man", Cat = "Exclusives", Value = "550K - 650K", Shiny = "10M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "6/10", ShinyStatus = "Stable", Trend = "Down -25%"},
	{Name = "Titan Titan Man", Cat = "Exclusives", Value = "35K", Shiny = "1M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -82.5%"},
	{Name = "Samurai Cameraman", Cat = "Exclusives", Value = "50K", Shiny = "1.5M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -75%"},
	{Name = "Dice Cameraman", Cat = "Exclusives", Value = "2K", Shiny = "50K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Santa Cameraman", Cat = "Exclusives", Value = "250K - 300K", Shiny = "450K", Demand = "1/10", Status = "Slowly Rising", ShinyDemand = "0.2/10", ShinyStatus = "Slowly Rising"},
	{Name = "Forcefield Speakerman", Cat = "Exclusives", Value = "25K", Demand = "0/10", Status = "Stable", ShinyDemand = "?/10", Trend = "Up 150%"},
	{Name = "Forcefield Cameraman", Cat = "Exclusives", Value = "40K - 65K", Demand = "5/10", Status = "Stable", ShinyDemand = "?/10", Trend = "Up 110%"},
	{Name = "Large Forcefield Cameraman", Cat = "Exclusives", Value = "125K", Demand = "6/10", Status = "Stable", ShinyDemand = "?/10", Trend = "Up 35614.3%"},
	{Name = "Titan Forcefield Man", Cat = "Exclusives", Value = "400K - 450K", Shiny = "2M", Demand = "6/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Up 325%"},
	{Name = "Titan Chimney Man", Cat = "Exclusives", Value = "3K", Shiny = "70K", Demand = "2/10", Status = "Stable", ShinyStatus = "Stable"},
	{Name = "Corrupted Titan Clock Man", Cat = "Exclusives", Value = "20K", Shiny = "400K", Demand = "3/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Forcefield Woman", Cat = "Exclusives", Value = "175K - 225K", Shiny = "1.5M - 2M", ShinyDuped = "450K", Demand = "3.5/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Up 14.3%"},
	{Name = "Trap Man", Cat = "Exclusives", Value = "1.25K", Demand = "0/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Octopus Cameraman", Cat = "Exclusives", Value = "500", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Titan Trap Man", Cat = "Exclusives", Value = "250K - 300K", Shiny = "7.5M - 10M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Titan Octopus Man", Cat = "Exclusives", Value = "1.5K", Shiny = "55K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Shrimp Speakerman", Cat = "Exclusives", Value = "6.5K", Demand = "2/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Crab Cameraman", Cat = "Exclusives", Value = "9.5K", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Octopus TV Man", Cat = "Exclusives", Value = "500", Demand = "1/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Backman", Cat = "Exclusives", Value = "900K", Shiny = "30M", Demand = "1/10", Status = "Slowly Dropping", ShinyDemand = "1/10", ShinyStatus = "Slowly Dropping", Trend = "Down -5.3%"},
	{Name = "Octopus VIP", Cat = "Exclusives", Value = "1.3M - 1.5M", Duped = "800K", Shiny = "13M - 15M", Demand = "6/10", Status = "Slowly Dropping", ShinyDemand = "7/10", ShinyStatus = "Stable", Trend = "Down -26.3%"},
	{Name = "Titan Angelic Cameraman", Cat = "Exclusives", Value = "85K", Shiny = "10M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Rising", Trend = "Down -66%"},
	{Name = "Samurai Speakerman", Cat = "Exclusives", Value = "25K", Demand = "0/10", Status = "Stable", ShinyDemand = "?/10"},
	{Name = "Shogun Cameraman", Cat = "Exclusives", Value = "45K - 55K", Shiny = "500K - 550K", Demand = "4/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -39.4%"},
	{Name = "Titan Samurai Speakerwoman", Cat = "Exclusives", Value = "200K - 250K", Shiny = "5M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Samurai Cameraman", Cat = "Exclusives", Value = "70K", Shiny = "8M - 10M", ShinyDuped = "5M", Demand = "3/10", Status = "Stable", ShinyDemand = "8.5/10", ShinyStatus = "Overpaid", Trend = "Down -22.2%"},
	{Name = "Zombie Titan TV Man", Cat = "Exclusives", Value = "125K", Shiny = "2M", Demand = "3/10", Status = "Stable", ShinyStatus = "Stable"},
	{Name = "Infected Plunger Man", Cat = "Exclusives", Value = "25K", Shiny = "600", Demand = "1/10", Status = "Dropping / Stable", ShinyDemand = "1/10", ShinyStatus = "Dropping"},
	{Name = "Infected Future Clockman", Cat = "Exclusives", Value = "30K", Shiny = "150K - 200K", Demand = "2/10", Status = " Stable", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Titan Infected Speakerman", Cat = "Exclusives", Value = "4M", Duped = "350K", Shiny = "850M", ShinyDuped = "150M", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "6/10", ShinyStatus = "Slowly Rising", Trend = "Down -33.3%"},
	{Name = "Infected Toilet", Cat = "Exclusives", Value = "30K", Shiny = "2M", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Dual Blade Samurai Cameraman", Cat = "Exclusives", Value = "2.6K", Shiny = "70K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Scientist Cameraman 1337", Cat = "Exclusives", Value = "550K - 600K", Shiny = "10M", Demand = "6/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Rising", Trend = "Down -25.8%"},
	{Name = "Printer Henchman", Cat = "Exclusives", Value = "200K - 225K", Shiny = "4.5M - 5M", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "???", ShinyStatus = "Stable"},
	{Name = "Titan Eggreaper", Cat = "Exclusives", Value = "35K - 50K", Shiny = "1M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Up 2025%"},
	{Name = "Tung Tung", Cat = "Exclusives", Value = "800", Shiny = "600", Demand = "1/10", Status = "Dropping / Stable", ShinyDemand = "1/10", ShinyStatus = "dropping"},
	{Name = "Tralalelo Tralala", Cat = "Exclusives", Value = "2.5K", Shiny = "12.5K", Demand = "1/10", Status = "Dropping / Stable", ShinyDemand = "1/10", ShinyStatus = "Dropping"},
	{Name = "Boneca Ambalabu", Cat = "Exclusives", Value = "2K", Shiny = "20K", Demand = "2/10", Status = "Dropping / Stable", ShinyDemand = "0"},
	{Name = "Brr Brr Patapim", Cat = "Exclusives", Value = "2.4K", Shiny = "20K", Demand = "0", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Galaxy Tung Tung", Cat = "Exclusives", Value = "350K", Shiny = "12M - 15M", ShinyDuped = "300K", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -51.7%"},
	{Name = "Hunter Astro Mutant", Cat = "Exclusives", Value = "6.5K", Shiny = "90K", Demand = "2/10", Status = "Stable", ShinyDemand = "0.5/10", ShinyStatus = "Stable"},
	{Name = "Chimpanzini Bananini", Cat = "Exclusives", Value = "2K", Shiny = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Bombombini Gusini", Cat = "Exclusives", Value = "7.5K", Shiny = "400", Demand = "1/10", Status = "Dropping / Stable", ShinyDemand = "0", ShinyStatus = "Dropping"},
	{Name = "Cappuccino Assassino", Cat = "Exclusives", Value = "2K", Shiny = "15K", Demand = "1/10", Status = "Dropping / Stable", ShinyDemand = "/10"},
	{Name = "Bombardiro Crocodilo", Cat = "Exclusives", Value = "20K", Shiny = "1M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Corrupt Bombardiro Crocodilo", Cat = "Exclusives", Value = "20K", Shiny = "20M", Demand = "1/10", Status = "Stable", ShinyDemand = "0.5/10", ShinyStatus = "Stable"},
	{Name = "Gamma Ray Sniper", Cat = "Exclusives", Value = "1.5M", Duped = "200K - 250K", Shiny = "800M", ShinyDuped = "100M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "5/10", ShinyStatus = "Slowly Rising", Trend = "Down -50%"},
	{Name = "Brutus The Bound", Cat = "Exclusives", Value = "30K", Shiny = "3.5M", Demand = "3/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Scientist Cameraman", Cat = "Exclusives", Value = "10K", Shiny = "157M", Demand = "3.5/10", Status = "Stable", ShinyDemand = "1", ShinyStatus = "Stable", Trend = "Down -55.6%"},
	{Name = "Titan Cameraman", Cat = "Exclusives", Value = "1.5K", Demand = "2/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Mech Bunny Titan", Cat = "Godly", Value = "50K", Shiny = "450M", Demand = "2/10", Status = "Slowly Rising", ShinyStatus = "Stable"},
	{Name = "Chief Clockman", Cat = "Godly", Value = "1M", Duped = "350K", Demand = "4/10", Status = "Slowly  Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Golden Future Large Clockman", Cat = "Godly", Value = "500K", Duped = "450K - 500K", Shiny = "950M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "5/10", ShinyStatus = "N/A"},
	{Name = "Titan Firework Man", Cat = "Godly", Value = "400K", Shiny = "975M", Demand = "2.4/10", Status = "Slowly Dropping", ShinyDemand = "7/10", ShinyStatus = "Overpaid", Trend = "Down -36%"},
	{Name = "Aquatitan Speakerman", Cat = "Godly", Value = "850K", Shiny = "67B", Demand = "4/10", Status = "Slowly Rising", ShinyDemand = "10/10", ShinyStatus = "Overpaid", Trend = "Down -8.1%"},
	{Name = "Boss Toilet", Cat = "Godly", Value = "22K", Demand = "3/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Volcanic Titan", Cat = "Godly", Value = "40K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -33.3%"},
	{Name = "Axe Upgraded Titan Speakerman", Cat = "Godly", Value = "10K", Shiny = "400K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable/Slowly Dropping", Trend = "Down -87.5%"},
	{Name = "Titan Pencil Woman", Cat = "Godly", Value = "300K - 350K", Shiny = "450M", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "Stable", Trend = "Down -45.8%"},
	{Name = "Eternal Clock Titan", Cat = "Godly", Value = "1K", Shiny = "100K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "stable"},
	{Name = "Chief Drillman", Cat = "Godly", Value = "1.75M", Duped = "1.5M", Shiny = "700M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Overpaid"},
	{Name = "Sergeant Drillman", Cat = "Godly", Value = "10K", Shiny = "450K - 500K", Demand = "3/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Down -35.7%"},
	{Name = "King Drillman", Cat = "Godly", Value = "75K", Shiny = "3M", Demand = "1.5/10", Status = "Stable", ShinyDemand = "0/10", ShinyStatus = "Stable", Trend = "Down -25%"},
	{Name = "Witch Camerawoman", Cat = "Godly", Value = "130K", Shiny = "30M", Demand = "1/10", Status = "Stable", ShinyDemand = "5/10", ShinyStatus = "Rising"},
	{Name = "Titan Doomspeaker", Cat = "Godly", Value = "75K", Shiny = "8M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Stable", Trend = "Down -78.6%"},
	{Name = "Upgraded Strider Toilet", Cat = "Godly", Value = "20K", Shiny = "500K - 550K", Demand = "2/10", Status = "Stable", ShinyDemand = "5/10", ShinyStatus = "Stable"},
	{Name = "Titan Centurion Speakerman", Cat = "Godly", Value = "45K", Shiny = "700K", Demand = "2/10", Status = "Stable", ShinyStatus = "Stable"},
	{Name = "Titan Turkey Man", Cat = "Godly", Value = "100K", Shiny = "8.5M - 10M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "1/10", ShinyStatus = "Stable", Trend = "Down -42.9%"},
	{Name = "Titan Dice Man", Cat = "Godly", Value = "300K - 350K", Shiny = "25M - 30M", Demand = "5/10", Status = "Slowly Dropping", ShinyDemand = "3.8/10", ShinyStatus = "Stable"},
	{Name = "Skibidi Claus", Cat = "Godly", Value = "23K", Shiny = "5K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Gingerbread House", Cat = "Godly", Value = "100K", Shiny = "1.2M", Demand = "4/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable", Trend = "Up 25%"},
	{Name = "Chill Clock Guy", Cat = "Godly", Value = "70K", Shiny = "4.5M - 5M", ShinyDuped = "1.5M", Demand = "2/10", Status = "Slowly Dropping", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Down -53.3%"},
	{Name = "Mystical Titan", Cat = "Godly", Value = "10K - 15K", Shiny = "1M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Camera Mothership", Cat = "Godly", Value = "70K", Shiny = "2.5M", Demand = "2/10", Status = "Stable", ShinyDemand = "1/10", Trend = "Down -72%"},
	{Name = "Rainbow Future Large Clockman", Cat = "Godly", Value = "50K", Shiny = "850K - 1M", Demand = "3.9/10", Status = "Slowly Rising", ShinyDemand = "1/10", ShinyStatus = "Slowly Rising", Trend = "Down -60%"},
	{Name = "Titan Swat Cameraman", Cat = "Godly", Value = "75K", Shiny = "3M", Demand = "4/10", Status = "4/10", ShinyDemand = "4/10", ShinyStatus = "Stable"},
	{Name = "Fallen Clockman", Cat = "Godly", Value = "125K", Shiny = "5M", Demand = "4.8/10", Status = "Slowly Dropping", ShinyDemand = "3/10", ShinyStatus = "Heavily Overpaid", Trend = "Down -61.5%"},
	{Name = "Love Blade Cameraman", Cat = "Godly", Value = "25K - 30K", Shiny = "600K - 650K", Demand = "2/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable/Slowly Dropping"},
	{Name = "Mafia Boss Cameraman", Cat = "Godly", Value = "30K - 35K", Shiny = "800K - 850K", Demand = "6/10", Status = "Stable", ShinyDemand = "5/10", ShinyStatus = "Slowly Rising", Trend = "Up 261.1%"},
	{Name = "Chicken Storm Drillman", Cat = "Godly", Value = "30K", Shiny = "950K", Demand = "2/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable", Trend = "Down -80%"},
	{Name = "Titan Paradox Drillman", Cat = "Godly", Value = "45K", Shiny = "800K", Demand = "2/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Oracle Speakerman", Cat = "Godly", Value = "500", Shiny = "8K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan CH4D Cameraman", Cat = "Godly", Value = "600", Shiny = "7K", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Present Man", Cat = "Godly", Value = "50K", Demand = "1/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Overpaid"},
	{Name = "Upgraded Titan Cinemaman", Cat = "Godly", Value = "10K - 15K", Shiny = "350K - 450K", Demand = "3/10", Status = "Stable", ShinyStatus = "Stable"},
	{Name = "Mafia Mutant", Cat = "Mythics", Value = "100", Shiny = "2K", Demand = "1/10", ShinyDemand = "0", ShinyStatus = "stable"},
	{Name = "Sinister Titan TV Man", Cat = "Mythics", Value = "30K", Demand = "4/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -64.7%"},
	{Name = "Large Firework Cameraman", Cat = "Mythics", Value = "150K", Demand = "3/10", Status = "Slowly Dropping", ShinyStatus = "N/A", Trend = "Down -33.3%"},
	{Name = "Large Laser Cameraman", Cat = "Mythics", Value = "2K - 3K", Shiny = "1.2K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -75%"},
	{Name = "Shotgun Cameraman", Cat = "Mythics", Value = "9K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Creator Pencilman", Cat = "Mythics", Value = "35K", Shiny = "8K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -82.5%"},
	{Name = "Starfall TV Man", Cat = "Mythics", Value = "1K", Shiny = "400K", Demand = "2/10", Status = "Stable", ShinyDemand = "3/10", ShinyStatus = "Stable"},
	{Name = "Scientist Drillman", Cat = "Mythics", Value = "100K", Shiny = "3M", Demand = "4/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Armored Drillman", Cat = "Mythics", Value = "12K", Shiny = "80K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -60%"},
	{Name = "Assassin Drillman", Cat = "Mythics", Value = "15K", Shiny = "75K", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Cheese Drillman", Cat = "Mythics", Value = "8K", Shiny = "2K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Katana Speakerwoman", Cat = "Mythics", Value = "1.5K - 2K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -82.5%"},
	{Name = "Healer TV Woman", Cat = "Mythics", Value = "150K", Demand = "1/10", Status = "Slowly Rising", ShinyStatus = "N/A", Trend = "Down -33.3%"},
	{Name = "Red Laser Cameraman", Cat = "Mythics", Value = "12K", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Titan Clover Man", Cat = "Mythics", Value = "175K - 200K", Shiny = "150K - 200K", ShinyDuped = "1", Demand = "2/10", Status = "Stable", ShinyDemand = "Not even demanded 😭 I guess 0.5/10", ShinyStatus = "Dropping Fast", Exists = "Dork sucks and if any dupers reading this u stink"},
	{Name = "Egg Launcher Cameraman", Cat = "Mythics", Value = "1K", Shiny = "8M - 10M", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -80%"},
	{Name = "Titan Bunny Cameraman", Cat = "Mythics", Value = "20K", Demand = "2/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Sword Clockman", Cat = "Mythics", Value = "15K", Shiny = "8K", Demand = "2/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Glitch Cameraman", Cat = "Mythics", Value = "1.5K - 2K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -82.5%"},
	{Name = "Upgraded Titan Speakerman", Cat = "Mythics", Value = "10K", Shiny = "2.4K", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Upgraded Titan Cameraman", Cat = "Mythics", Value = "2K - 3K", Demand = "3/10", Status = "Stable", ShinyStatus = "N/A", Trend = "Down -83.3%"},
	{Name = "Titan Cinemaman", Cat = "Mythics", Value = "10K", Shiny = "200K - 250K", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Corrupted Cameraman", Cat = "Mythics", Value = "1.25M", Duped = "200K - 225K", Demand = "5/10", Status = "Slowly Dropping", Trend = "Down -54.5%"},
	{Name = "Scientist Clockman", Cat = "Mythics", Value = "100K - 150K", Demand = "4/10", Status = "Stable"},
	{Name = "Shadow TV Man", Cat = "Mythics", Value = "2K - 3K", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -83.3%"},
	{Name = "Future Large Clockman", Cat = "Mythics", Value = "20K", Shiny = "2.5M", Demand = "4/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "stable"},
	{Name = "Military Mutant Toilet Girl", Cat = "Mythics", Value = "5K - 10K", Shiny = "3K", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -55.9%"},
	{Name = "Arachnid Militant Toilet", Cat = "Mythics", Value = "2K - 3K", Shiny = "1.2M", Demand = "1/10", Status = "Stable", ShinyDemand = "0.1/10", ShinyStatus = "Stable", Trend = "Down -97.5%"},
	{Name = "Titan Sand Man", Cat = "Mythics", Value = "10K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -95%"},
	{Name = "Upgraded Mech Cameraman", Cat = "Mythics", Value = "1.5K - 2K", Shiny = "5K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -86.5%"},
	{Name = "Titan Sigma Man", Cat = "Mythics", Value = "50K", Demand = "1/10", Status = "Stable", Trend = "Down -54.5%"},
	{Name = "Mace Camerawoman", Cat = "Mythics", Value = "10K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Guardian Clockman", Cat = "Mythics", Value = "15K", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Large Clockman", Cat = "Mythics", Value = "100K - 150K", Shiny = "100M", Demand = "2/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Knife Upgraded Titan Speakerman", Cat = "Mythics", Value = "2K - 3K", Shiny = "15K", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -83.3%"},
	{Name = "Vampire Cameraman", Cat = "Mythics", Value = "80K - 100K", Shiny = "8M - 10M", Demand = "3/10", Status = "Slowly Dropping", ShinyDemand = "0.4/10", ShinyStatus = "Slowly Rising", Trend = "Down -64%"},
	{Name = "Titan Heart Man", Cat = "Mythics", Value = "12K", Shiny = "3K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Grim Reaperman", Cat = "Mythics", Value = "60K", Shiny = "1M", Demand = "2/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable", Trend = "Down -53.8%"},
	{Name = "Bald Toilet", Cat = "Mythics", Value = "8K", Shiny = "9.5K", Demand = "3/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Barbarian Large TV Man", Cat = "Mythics", Value = "10K", Shiny = "900", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Turkey Herder Speakerman", Cat = "Mythics", Value = "50K", Shiny = "1M", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Astro Gun Cameraman", Cat = "Mythics", Value = "10K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Titan Boombox Man", Cat = "Mythics", Value = "100K", Shiny = "200M", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", Trend = "Down -82.6%"},
	{Name = "Mutant Toilet", Cat = "Mythics", Value = "10K", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Strider Toilet", Cat = "Mythics", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -80%"},
	{Name = "Solar Flare TV Man", Cat = "Mythics", Value = "250K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Torch TV Man", Cat = "Mythics", Value = "12K", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Mage Cameraman", Cat = "Mythics", Value = "15K", Shiny = "3.5K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Snowman", Cat = "Mythics", Value = "5K", Shiny = "600", Demand = "0", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Frozen Speakerman", Cat = "Mythics", Value = "10K", Shiny = "1.2K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Knee Surgery Clockman", Cat = "Mythics", Value = "15K", Shiny = "1.1M", Demand = "4/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Slowly Rising"},
	{Name = "Titan Motherboard", Cat = "Mythics", Value = "30K", Shiny = "4K", Demand = "5/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable", Trend = "Down -66.7%"},
	{Name = "Buff Mutant Toilet", Cat = "Mythics", Value = "15K", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Smooth Toilet", Cat = "Mythics", Value = "11K", Shiny = "1.8K", Demand = "0", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Titan Mogman", Cat = "Mythics", Value = "175K", Shiny = "2M", Demand = "4/10", Status = "Stable", ShinyDemand = "2/10", ShinyStatus = "Stable"},
	{Name = "Upgraded Camerawoman", Cat = "Mythics", Value = "15K", Shiny = "2K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Sniper Cameraman", Cat = "Mythics", Value = "16K", Shiny = "50K - 100K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Hammer Pencilman", Cat = "Mythics", Value = "325K", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Clock Clockman", Cat = "Mythics", Value = "15K", Shiny = "0", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Heartbroken TV Man", Cat = "Mythics", Value = "7K", Shiny = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Bladestorm Brute", Cat = "Mythics", Value = "5K", Shiny = "150K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Santa TV Man", Cat = "Mythics", Value = "50K - 65K", Shiny = "40M", Demand = "6/10", Status = "Stable", ShinyDemand = "0.5/10", ShinyStatus = "Underpaid For", Trend = "Up 43.8%"},
	{Name = "Chef TV Man", Cat = "Mythics", Value = "250K - 300K", Duped = "300K", Demand = "1.9/10", Status = "Slowly Dropping", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -42.1%"},
	{Name = "Ninja Cameraman", Cat = "Legendary", Value = "80", Demand = "1/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Laser Cameraman Car", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable"},
	{Name = "Mech Cameraman", Cat = "Legendary", Value = "120", Demand = "0", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Titan Speakerman", Cat = "Legendary", Value = "1K", Demand = "1/10", Status = "Stable"},
	{Name = "Titan TV Man", Cat = "Legendary", Value = "1.2K", Demand = "1/10", Status = "Stable", ShinyDemand = "3000", ShinyStatus = "Unstable"},
	{Name = "Secret Agent", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable"},
	{Name = "Dancing Speakerwoman", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "N/A"},
	{Name = "Sinister Cameraman", Cat = "Legendary", Value = "50K - 75K", Demand = "1/10", Status = "slowly rising", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -75%"},
	{Name = "Large Turkey Speakerman", Cat = "Legendary", Value = "45K", Demand = "1.5/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Elf Camerawoman", Cat = "Legendary", Value = "1.5K", Demand = "1/10", Status = "Stable"},
	{Name = "Frost DJ Speakerman", Cat = "Legendary", Value = "15K", Demand = "3/10", Status = "slowly rising", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -25%"},
	{Name = "Laser Gun Cameraman", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Hunter Cameraman", Cat = "Legendary", Value = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Dual Bat Speakerman", Cat = "Legendary", Value = "150", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Minigun Camerawoman", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Spear Speakerman", Cat = "Legendary", Value = "120", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Cupid Cameraman", Cat = "Legendary", Value = "20K", Shiny = "80M", Demand = "2/10", Status = "Stable", ShinyDemand = "4/10", ShinyStatus = "Stable"},
	{Name = "Speaker Large TV Man", Cat = "Legendary", Value = "120", Demand = "0/10", Status = "Stable", ShinyStatus = "N/A"},
	{Name = "Leprechaun Cameraman", Cat = "Legendary", Value = "10K", Demand = "2/10", Status = "Stable", Trend = "Down -63.6%"},
	{Name = "Large Bunnyman", Cat = "Legendary", Value = "5K", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Dual Blade Bunnyman", Cat = "Legendary", Value = "10", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Mewing TV Man", Cat = "Legendary", Value = "20K", Shiny = "9223372036.85B", Demand = "2/10", Status = "Slowly Risng", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -20%"},
	{Name = "Alarm Clockman", Cat = "Legendary", Value = "5K", Demand = "2/10", Status = "Stable"},
	{Name = "Clock Spider", Cat = "Legendary", Value = "9K", Demand = "1/10", Status = "Overpaid", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Classic Cameraman", Cat = "Legendary", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A", Trend = "Down -90%"},
	{Name = "Surfer TV Man", Cat = "Legendary", Value = "10K", Demand = "2/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Sand Wizard Cameraman", Cat = "Legendary", Value = "8K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Coconut Cameraman", Cat = "Legendary", Value = "25K", Demand = "4/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Airplane Toilet", Cat = "Legendary", Value = "200", Demand = "0/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Rocket Launcher Toilet", Cat = "Legendary", Value = "500", Demand = "/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Lifeguard Speakerman", Cat = "Legendary", Value = "200K", Demand = "5/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Seagull Cameraman", Cat = "Legendary", Value = "6K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "DJ Toilet", Cat = "Legendary", Value = "1K", Demand = "0/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Influencer Cameraman", Cat = "Legendary", Value = "15K", Demand = "4/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Cameraman Car", Cat = "Legendary", Value = "200", Demand = "0/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Pencil Helicopter", Cat = "Legendary", Value = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Stopwatch Cameraman", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Hourglass Speakerman", Cat = "Legendary", Value = "1", Demand = "0/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Dark Drillman", Cat = "Legendary", Value = "7K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Drill Helicopter", Cat = "Legendary", Value = "15K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Corporal Drillman", Cat = "Legendary", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Evil TV Man", Cat = "Legendary", Value = "20K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Skeleton Cameraman", Cat = "Legendary", Value = "9K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Upgraded Mafia Toilet", Cat = "Legendary", Value = "200", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Chariot Cameraman", Cat = "Legendary", Value = "50", Shiny = "200", Demand = "0", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Turkey Clockman", Cat = "Legendary", Value = "10K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Mystical Camerawoman", Cat = "Legendary", Value = "4K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Present Speakerman", Cat = "Legendary", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Toy Clockman", Cat = "Legendary", Value = "1.5K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Future Cameraman", Cat = "Legendary", Value = "500", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Robot Cameraman", Cat = "Legendary", Value = "35K", Shiny = "35M", Demand = "5/10", Status = "Stable", ShinyDemand = "0.1/10", ShinyStatus = "Unstable", Trend = "Down -86%"},
	{Name = "Teddy Bear Speakerman", Cat = "Legendary", Value = "100", Demand = "0/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Sandshield Soldier", Cat = "Legendary", Value = "300", Shiny = "300", Demand = "0/10", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Upgraded Toilet Scientist", Cat = "Legendary", Value = "20", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Jetpack Speakerman", Cat = "Legendary", Value = "100", Demand = "0", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Dark Speakerman", Cat = "Legendary", Value = "100", Demand = "1/10", Status = "Stable", ShinyDemand = "5/10", ShinyStatus = "N/A"},
	{Name = "Surveillance Camerawoman", Cat = "Epics", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Large TV Man", Cat = "Epics", Value = "5", Demand = "0.1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Medic Cameraman", Cat = "Epics", Value = "60", Demand = "1/10", Status = "Stable"},
	{Name = "Camera Attack Helicopter", Cat = "Epics", Value = "50", Demand = "0/10", Status = "Stable"},
	{Name = "Pumpkin Farmer", Cat = "Epics", Value = "70K", Demand = "1/10", Status = "Stable"},
	{Name = "Rocket Cameraman", Cat = "Epics", Value = "3", Demand = "0/10", Status = "10"},
	{Name = "Turkey Cameraman", Cat = "Epics", Value = "5K", Demand = "1/10", Status = "Stable"},
	{Name = "Bat Speakerman", Cat = "Epics", Value = "70", Demand = "0/10", Status = "Stable"},
	{Name = "Easter Speakerman", Cat = "Epics", Value = "15", Demand = "1/10", Status = "Stable"},
	{Name = "Microwave Man", Cat = "Epics", Value = "6K", Demand = "1/10", Status = "Stable"},
	{Name = "Cuckoo Clockman", Cat = "Epics", Value = "30", Demand = "0.1", Status = "Stable", Trend = "Down -98.5%"},
	{Name = "Ice Cream Speakerman", Cat = "Epics", Value = "500", Demand = "0/10", Status = "Stable"},
	{Name = "Flamethrower Toilet", Cat = "Epics", Value = "100", Demand = "0/10", Status = "Stable"},
	{Name = "Volleyball Speakerman", Cat = "Epics", Value = "4.5K", Demand = "1/10", Status = "Stable", Trend = "Down -77.5%"},
	{Name = "Pineapple Speakerman", Cat = "Epics", Value = "50", Demand = "0/10", Status = "Stable"},
	{Name = "Alpha Speakerman", Cat = "Epics", Value = "300", Demand = "1/10", Status = "Stable"},
	{Name = "Orbital Camera", Cat = "Epics", Value = "3", Demand = "0/10", Status = "Stable"},
	{Name = "Pencil Mech", Cat = "Epics", Value = "7K", Demand = "0/10", Status = "Stable"},
	{Name = "Calender Speakerman", Cat = "Epics", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Large Drillman", Cat = "Epics", Value = "20", Demand = "0/10", Status = "Stable"},
	{Name = "Layered Drillman", Cat = "Epics", Value = "20", Demand = "0/10", Status = "Stable"},
	{Name = "Headless Speakerman", Cat = "Epics", Value = "250", Demand = "0/10", Status = "Stable"},
	{Name = "Cat Toilet", Cat = "Epics", Value = "30", Demand = "0/10", Status = "Stable"},
	{Name = "Gladiator Speakerman", Cat = "Epics", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Turkey Drillman", Cat = "Epics", Value = "70", Demand = "0/10", Status = "Stable "},
	{Name = "Magician Speakerman", Cat = "Epics", Value = "120", Demand = "0/10", Status = "Stable"},
	{Name = "Candy Cane Cameraman", Cat = "Epics", Value = "50", Demand = "0/10", Status = "Stable"},
	{Name = "Computer Speakerman", Cat = "Epics", Value = "500", Demand = "1/10", Status = "Stable"},
	{Name = "Bomb Clockman", Cat = "Epics", Value = "2K", Demand = "0/10", Status = "Stable"},
	{Name = "Chocolate Cameraman", Cat = "Epics", Value = "50", Demand = "0/10", Status = "Stable"},
	{Name = "Large Cameraman", Cat = "Epics", Value = "10", Demand = "0/10", Status = "Stable"},
	{Name = "Camera Helicopter", Cat = "Epics", Value = "100", Demand = "0/10", Status = "Stable"},
	{Name = "Upgraded Refined Drillman", Cat = "Rares", Value = "5", Demand = "7/10"},
	{Name = "Candy Launcher Speakerman", Cat = "Rares", Value = "1K", Demand = "1/10"},
	{Name = "Thumbs Up Speakerman", Cat = "Rares", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Turkey TV Man", Cat = "Rares", Value = "5", Demand = "2/10", Status = "Stable"},
	{Name = "Gun Pencilman", Cat = "Rares", Value = "5", Demand = "0.1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Scientist Toilet", Cat = "Rares", Value = "5", Demand = "0.1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Mafia Toilet", Cat = "Rares", Value = "3", Demand = "0/10", Status = "Stable"},
	{Name = "Sunglasses Speakerman", Cat = "Rares", Value = "1", Demand = "0/10", Status = "Stable "},
	{Name = "Pendulum Clockman", Cat = "Rares", Value = "500", Demand = "7/10"},
	{Name = "Ohio Cameraman", Cat = "Rares", Value = "67", Demand = "0.01/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Speakerwoman's Rose Farm", Cat = "Rares", Value = "8K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Firework Cameraman", Cat = "Rares", Value = "500", Demand = "7/10", ShinyStatus = "N/A"},
	{Name = "Turkey Speakerman", Cat = "Rares", Value = "2K", Shiny = "75M", Demand = "2/10"},
	{Name = "Brown Suit Cameraman", Cat = "Rares", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Monster Speakerman", Cat = "Rares", Value = "9K", Demand = "2/10", Status = "Stable"},
	{Name = "Large Speakerman", Cat = "Rares", Value = "1", Demand = "0/10", Status = "Stable"},
	{Name = "Speaker Helicopter", Cat = "Rares", Value = "50", Demand = "7/10"},
	{Name = "TV Man", Cat = "Rares", Value = "1", Demand = "0.01/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Trick or Treat Cameraman", Cat = "Uncommon", Value = "1K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Refined Drillman", Cat = "Uncommon", Value = "3", Demand = "0.1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Pencilman", Cat = "Uncommon", Value = "1", Demand = "0.1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Camo Toilet", Cat = "Uncommon", Value = "3", Demand = "0/10", Status = "Stable"},
	{Name = "Sparkler Cameraman", Cat = "Uncommon", Value = "1K", Demand = "0/10", Status = "Stable"},
	{Name = "Lucky Speakerman", Cat = "Uncommon", Value = "100", Demand = "1/10", Status = "Stable"},
	{Name = "Large Heart Speakerman", Cat = "Uncommon", Value = "200", Demand = "1/10", Status = "Stable"},
	{Name = "Sneaky Speakerman", Cat = "Uncommon", Value = "5K", Demand = "1/10", Status = "Stable", ShinyDemand = "N/A", ShinyStatus = "N/A"},
	{Name = "Scary Speakerman", Cat = "Uncommon", Value = "7K", Demand = "1/10", Status = "Stable", ShinyDemand = "1.9/10", ShinyStatus = "Stable"},
	{Name = "Car Speakerman", Cat = "Uncommon", Value = "1", Shiny = "15", Demand = "0.01/10", Status = "Stable", ShinyDemand = "0.001/10", ShinyStatus = "0.001/10"},
	{Name = "Cameraman", Cat = "Uncommon", Value = "1", Shiny = "15", Demand = "0", Status = "Stable", ShinyDemand = "0", ShinyStatus = "Stable"},
	{Name = "Admin Crate", Cat = "Crates", Value = "15K - 20K", Demand = "1/10"},
	{Name = "Blade Speakerman", Cat = "Exclusives", Value = "100", Shiny = "5K", Demand = "1/10"},
	{Name = "Camera Cornucopia", Cat = "Mythics", Value = "10K - 15K", Shiny = "100K - 125K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Camera Turkey", Cat = "Godly", Value = "15K - 20K", Shiny = "250K - 275K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Chaotic Crate", Cat = "Crates", Value = "2K - 3.5K", Demand = "0/10", Status = "Stable"},
	{Name = "Cherry Blossom Crate", Cat = "Crates", Value = "15K - 20K", Demand = "1/10", Status = "Stable", Trend = "Down -69.6%"},
	{Name = "Clone Crate", Cat = "Crates", Value = "100K", Demand = "2/10", Status = "Stable", Trend = "Down -38.5%"},
	{Name = "Clone Titan Cameraman", Cat = "Godly", Value = "80K - 150K", Shiny = "1.5M", Demand = "1/10", Status = "Slowly Dropping", ShinyStatus = "3/10"},
	{Name = "Clone Titan Speakerman", Cat = "Mythics", Value = "15K - 20K", Shiny = "450K - 550K", Demand = "2/10", Status = "Stable", ShinyDemand = "2/10"},
	{Name = "Clone Titan TV Man", Cat = "Ultimates", Value = "1M - 1.1M", Shiny = "15M - 20M", Demand = "3/10", Status = "Slowly Dropping", Trend = "Down -30%"},
	{Name = "Corn Farmer", Cat = "Exclusives", Value = "55K - 65K", Shiny = "750K - 850K", Demand = "3.5/10", Status = "Slowly Dropping", ShinyDemand = "4/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Cornucopia Crate", Cat = "Crates", Value = "25K - 35K", Demand = "2/10", Status = "Slowly Dropping"},
	{Name = "Corrupted Crate", Cat = "Crates", Value = "5K - 10K", Demand = "0/10", Status = "Stable"},
	{Name = "Cyber Titan Cameraman", Cat = "Exclusives", Value = "100K", Shiny = "1M - 1.5M", Demand = "2/10", Status = "Slowly Dropping", Trend = "Down -50%"},
	{Name = "Easter Crate", Cat = "Crates", Value = "25K - 35K", Demand = "1/10", Status = "Stable"},
	{Name = "Evil Speakerman", Cat = "Basic", Value = "20", Shiny = "500K - 550K", Demand = "1/10", Trend = "Down -99.6%"},
	{Name = "Frozen Clocklands Crate", Cat = "Crates", Value = "20K - 35K", Demand = "1/10", Status = "Stable"},
	{Name = "Hot Summer Crate", Cat = "Crates", Value = "250K - 300K", Demand = "2/10", Status = "Stable", Trend = "Down -31.2%"},
	{Name = "Infected Crate", Cat = "Crates", Value = "45K - 65K", Demand = "Stable", Status = "1/10"},
	{Name = "Italian Crate", Cat = "Crates", Value = "15K - 25K", Demand = "0/10", Status = "Stable"},
	{Name = "Italian Crate 2", Cat = "Crates", Value = "20K - 30K", Demand = "0/10", Status = "Stable"},
	{Name = "Jeffrey", Cat = "Ultimates", Value = "1.5M", Shiny = "20M - 25M", Demand = "3/10", Status = "Slowly Dropping", Trend = "Down -33.3%"},
	{Name = "Larry", Cat = "Godly", Value = "10K", Shiny = "250K", Demand = "1/10", Trend = "Down -50%"},
	{Name = "Laser Plungerwoman", Cat = "Mythics", Value = "2K", Shiny = "10K", Demand = "1/10"},
	{Name = "Lucky Crate", Cat = "Crates", Value = "25K - 35K", Demand = "1/10", Status = "Stable"},
	{Name = "Mafia Crate", Cat = "Crates", Value = "3K - 4.5K", Demand = "0/10", Status = "Stable"},
	{Name = "OG Camera Crate", Cat = "Crates", Value = "35K - 55K", Demand = "1/10", Status = "Stable"},
	{Name = "Owner Cameraman", Cat = "Ultimates", Value = "1.5M", Shiny = "100M", Demand = "4/10", Status = "Slowly Dropping", ShinyDemand = "6.5/10", ShinyStatus = "Stable", Trend = "Down -33.3%"},
	{Name = "Pie Cameraman", Cat = "Rares", Value = "1K - 2.5K", Shiny = "15K - 25K", Demand = "Stable", Status = "0/10", ShinyDemand = "0/10", ShinyStatus = "Stable"},
	{Name = "Pie Crate", Cat = "Crates", Value = "5K - 10K", Demand = "1/10", Status = "Stable"},
	{Name = "Pilgrim Cameraman", Cat = "Epics", Value = "5K - 10K", Shiny = "35K - 55K", Demand = "1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Raid Crate", Cat = "Crates", Value = "10K - 15K", Demand = "1/10", Status = "Stable"},
	{Name = "Ram Tv Man", Cat = "Godly", Value = "150K", Shiny = "4M - 4.5M", Demand = "2/10", Status = "Stable"},
	{Name = "Ruined Crate", Cat = "Crates", Value = "85K - 100K", Demand = "1/10", Status = "Stable"},
	{Name = "Scarescrow Cameraman", Cat = "Legendary", Value = "10K - 15K", Shiny = "250K - 300K", Demand = "0/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Scarf Tv Man", Cat = "Rares", Value = "500", Shiny = "1K", Demand = "1/10"},
	{Name = "Scientist Speakerman", Cat = "Exclusives", Value = "35K", Shiny = "550K - 750K", Demand = "1/10"},
	{Name = "Sledgehammer Speakerman", Cat = "Exclusives", Value = "250", Shiny = "10K", Demand = "1/10"},
	{Name = "Speakerman Armada Crate", Cat = "Crates", Value = "500", Demand = "1/10"},
	{Name = "Speed Run Crate", Cat = "Crates", Value = "3K - 5K", Demand = "0/10", Status = "Stable"},
	{Name = "Titan Admin Cameraman", Cat = "Exclusives", Value = "75K - 100K", Shiny = "1M - 1.5M", Demand = "1/10"},
	{Name = "Titan Pilgrim Cameraman", Cat = "Ultimates", Value = "200K - 250K", Shiny = "3.5M - 4M", Demand = "3.5/10", Status = "Unstable", ShinyDemand = "4/10", ShinyStatus = "Slowly Dropping"},
	{Name = "Titan Santa Tv Man", Cat = "Exclusives", Value = "150K - 200K", Shiny = "1.5M", Demand = "3/10", Status = "Slowly Dropping"},
	{Name = "Wastelands Crate", Cat = "Crates", Value = "65K - 85K", Demand = "1/10", Status = "Stable"},
	{Name = "Beach Cameraman", Cat = "Epics", Value = "300", Demand = "0/10", Status = "Stable"},
	{Name = "Reindeer Speakerman", Cat = "Epics", Value = "300", Demand = "1/10", Status = "Stable"},
	{Name = "Titan Speaker Strider", Cat = "Exclusives", Value = "55K - 60K", Shiny = "375K - 400K", Demand = "1/10", ShinyDemand = "2/10"},
	{Name = "Swat Toilet", Cat = "Mythics", Value = "25K - 30K", Shiny = "5M", Demand = "0.1/10", Status = "Stable", ShinyDemand = "1/10", ShinyStatus = "Stable"},
	{Name = "Titan Speakerman 3.0", Cat = "Celestials", Value = "8M - 10M", Demand = "6/10", Status = "Slowly Dropping", Trend = "Down -18.2%"},
}

-- Field order and labels shown on each row, grouped into lines
local LINES = {
	{ { "Value", "Value" }, { "Duped", "Duped" }, { "Shiny", "Shiny" }, { "ShinyDuped", "Shiny Duped" } },
	{ { "Demand", "Demand" }, { "Status", "Status" }, { "ShinyDemand", "Shiny Demand" }, { "ShinyStatus", "Shiny Status" } },
	{ { "Exists", "Exists" }, { "EverExisted", "Ever Existed" }, { "Trend", "Trend" } },
}

local function esc(s)
	return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function rowText(item)
	local out = { string.format('<b>%s</b>  <font color="#9aa0aa">[%s]</font>', esc(item.Name), esc(item.Cat)) }
	for _, line in ipairs(LINES) do
		local parts = {}
		for _, f in ipairs(line) do
			if item[f[1]] then
				table.insert(parts, string.format('<font color="#9aa0aa">%s:</font> %s', f[2], esc(item[f[1]])))
			end
		end
		if #parts > 0 then
			table.insert(out, table.concat(parts, "  |  "))
		end
	end
	return table.concat(out, "\n")
end

-- Executors: gethui/CoreGui keep the GUI out of the game's PlayerGui; Studio falls back to PlayerGui
local parent
pcall(function()
	parent = gethui and gethui() or game:GetService("CoreGui")
end)
if not parent then
	parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local old = parent:FindFirstChild("TTDValueList")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TTDValueList"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local ok = pcall(function() gui.Parent = parent end)
if not ok then gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui") end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(380, 420)
main.Position = UDim2.new(0.5, -190, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundColor3 = Color3.fromRGB(34, 37, 46)
title.BorderSizePixel = 0
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextColor3 = Color3.new(1, 1, 1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Text = "   TTD Value List (" .. #DATA .. ")"
title.Active = true
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 8)

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(28, 24)
close.Position = UDim2.new(1, -32, 0, 4)
close.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
close.Font = Enum.Font.GothamBold
close.TextSize = 14
close.TextColor3 = Color3.new(1, 1, 1)
close.Text = "X"
close.Parent = title
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 6)
close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

local search = Instance.new("TextBox")
search.Size = UDim2.new(1, -16, 0, 26)
search.Position = UDim2.fromOffset(8, 38)
search.BackgroundColor3 = Color3.fromRGB(40, 43, 52)
search.BorderSizePixel = 0
search.Font = Enum.Font.Gotham
search.TextSize = 13
search.TextColor3 = Color3.new(1, 1, 1)
search.PlaceholderText = "Search unit..."
search.PlaceholderColor3 = Color3.fromRGB(140, 145, 155)
search.Text = ""
search.ClearTextOnFocus = false
search.Parent = main
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 6)

local list = Instance.new("ScrollingFrame")
list.Size = UDim2.new(1, -16, 1, -76)
list.Position = UDim2.fromOffset(8, 70)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 4
list.ScrollBarImageColor3 = Color3.fromRGB(120, 125, 140)
list.CanvasSize = UDim2.new()
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.ScrollingDirection = Enum.ScrollingDirection.Y
list.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = list

local rows = {}
for i, item in ipairs(DATA) do
	local row = Instance.new("TextLabel")
	row.LayoutOrder = i
	row.Size = UDim2.new(1, -8, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundColor3 = Color3.fromRGB(32, 35, 43)
	row.BorderSizePixel = 0
	row.Font = Enum.Font.Gotham
	row.TextSize = 12
	row.TextColor3 = Color3.fromRGB(230, 232, 236)
	row.TextXAlignment = Enum.TextXAlignment.Left
	row.TextYAlignment = Enum.TextYAlignment.Top
	row.TextWrapped = true
	row.RichText = true
	row.Text = rowText(item)
	row.Parent = list
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
	local pad = Instance.new("UIPadding", row)
	pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 6), UDim.new(0, 6)
	pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 5), UDim.new(0, 5)
	rows[i] = { row = row, key = item.Name:lower() .. " " .. item.Cat:lower() }
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	local q = search.Text:lower()
	for _, r in ipairs(rows) do
		r.row.Visible = q == "" or r.key:find(q, 1, true) ~= nil
	end
	list.CanvasPosition = Vector2.zero
end)

-- Drag by the title bar (mouse and touch)
local dragging, dragStart, startPos
title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging, dragStart, startPos = true, input.Position, main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)
