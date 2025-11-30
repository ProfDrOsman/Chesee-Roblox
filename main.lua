--[[  __         __          __________
     /  \       /  \        / ________/     
	/ /\ \     / /\ \      / /_______                             
   / /  \ \   / /  \ \    /_______  /  
  /	/    \ \_/ /    \ \  ________/ /    
 / /      \___/      \ \/_________/         
 🍊 MANDALİNA STUDIO © 2025 By ProfDrOsman 🍊
    [Automatic Chesee Explosion Model] 
    github.com/ProfDrOsman
    github.com/MandalinaStudio
]]--

local textchatservice = game:GetService("TextChatService")
local players = game:GetService("Players")
--servisleri çağırdık 

local function boom(player)
	--patlama fonksiyonu
	local character = player.Character
	--karakter tanımlanır
	local rootpart = character:WaitForChild("HumanoidRootPart")
	--patlamının yeri
	local explosion = Instance.new("Explosion") 
	explosion.Parent = workspace
	explosion.Position = rootpart.Position
	print("oyuncu başarı ile patlatıldı")
end

players.PlayerAdded:Connect(function(player)
	--oyuncu oyuna girdiğinde fonksiyon çalışır
	player.Chatted:Connect(function(message)
		--oyuncu chat e bişi yazınca bu fonksiyon çalışır
		local plrmessage = string.lower(message)
		--oyuncunun yazdığı mesajı tanımlıyoz 
		if plrmessage == "chesee" or plrmessage == "chesee!" or plrmessage == "/chesee" then
			-- oyuncunun yadığı mesajın chesee olup olmadığı doğrulanır
			print("chesee")
			boom(player)
			--patlama fonksiyonu çalışır
		end
		
	end)

end)
