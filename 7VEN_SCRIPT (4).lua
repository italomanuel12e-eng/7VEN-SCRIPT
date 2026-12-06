-- 7VEN SCRIPT | Menu escuro com degradê vermelho
-- Funciona como LocalScript ou via loadstring(game:HttpGet("LINK_RAW"))()
-- Créditos: kikobots | Discord: https://discord.gg/hC9sUpvfB

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local PathfindingService = game:GetService("PathfindingService")

local meuJogador = Players.LocalPlayer
local playerGui = meuJogador:WaitForChild("PlayerGui")

local DISCORD = "https://discord.gg/hC9sUpvfB"

-- Cores
local VERMELHO = Color3.fromRGB(220, 38, 38)
local VERMELHO_ESCURO = Color3.fromRGB(120, 12, 12)
local FUNDO = Color3.fromRGB(12, 12, 14)
local LINHA_BG = Color3.fromRGB(30, 30, 33)
local BORDA = Color3.fromRGB(52, 52, 58)
local TRILHO_OFF = Color3.fromRGB(38, 38, 42)
local TEXTO = Color3.fromRGB(245, 245, 247)
local MUTE = Color3.fromRGB(150, 150, 158)

local TRANSP_PAINEL = 0.08 -- 0 = sólido, 1 = invisível

local function arredondar(obj, raio)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, raio)
	c.Parent = obj
end

local function borda(obj, cor, transp)
	local s = Instance.new("UIStroke")
	s.Color = cor
	s.Thickness = 1
	s.Transparency = transp or 0
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = obj
	return s
end

-- Arrasta "alvo" ao puxar "alca". Se foi só um toque, chama aoTocar.
local bloqueioArrasto = false -- true enquanto um slider está sendo usado

local function arrastar(alca, alvo, aoTocar)
	alca.Active = true
	local arrastando, inicio, posInicial, moveu = false, nil, nil, false

	alca.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			arrastando, moveu = true, false
			inicio = input.Position
			posInicial = alvo.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					arrastando = false
					if not moveu and aoTocar then aoTocar() end
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - inicio
			if d.Magnitude > 6 then moveu = true end
			if moveu and not bloqueioArrasto then
				alvo.Position = UDim2.new(
					posInicial.X.Scale, posInicial.X.Offset + d.X,
					posInicial.Y.Scale, posInicial.Y.Offset + d.Y
				)
			end
		end
	end)
end

local function texto(pai, txt, tam, cor, bold, centro)
	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Size = UDim2.new(1, 0, 1, 0)
	t.Text = txt
	t.TextSize = tam
	t.TextColor3 = cor
	t.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
	t.TextXAlignment = centro and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
	t.Parent = pai
	return t
end

------------------------------------------------------------
-- SISTEMA DE KEY
-- Cada key vale em qualquer conta e pode ser usada quantas vezes quiser.
------------------------------------------------------------
local KEYS = {
	["7V-2273-V92B-9N5G"] = true,
	["7V-23WA-KS3K-CEDP"] = true,
	["7V-2BEQ-4Y6U-LMXN"] = true,
	["7V-2BN7-P6XZ-9MAY"] = true,
	["7V-2GDH-P3EJ-GPXY"] = true,
	["7V-2GQ5-NKVZ-WJ87"] = true,
	["7V-2HYA-B336-4JBK"] = true,
	["7V-2NJQ-QKK6-VXHN"] = true,
	["7V-2PAB-CRAJ-WBAK"] = true,
	["7V-2PKA-6HV7-B846"] = true,
	["7V-2QKU-2NY4-UGAM"] = true,
	["7V-2RWT-CU87-G85T"] = true,
	["7V-2SYY-FH9U-4QF5"] = true,
	["7V-2U5H-9487-Q2QE"] = true,
	["7V-2VCC-TT5L-YBEN"] = true,
	["7V-325F-MRVL-HCLB"] = true,
	["7V-326C-C5DV-K774"] = true,
	["7V-32B5-D2CA-YHXG"] = true,
	["7V-37B8-CVSV-WK4V"] = true,
	["7V-383Z-FU8B-M9CP"] = true,
	["7V-3842-5R8U-TEHV"] = true,
	["7V-3B2F-YG4R-FKG7"] = true,
	["7V-3E4N-QQQ3-RYCD"] = true,
	["7V-3ELD-B6VV-JZYL"] = true,
	["7V-3EUL-93CU-7CC5"] = true,
	["7V-3GBG-Y5XH-WESG"] = true,
	["7V-3Q7E-RHS6-KFHL"] = true,
	["7V-3RWS-MZTU-LLUM"] = true,
	["7V-3UB6-9XJU-EYTF"] = true,
	["7V-3VJH-NVDX-WN5N"] = true,
	["7V-3YRJ-5MFN-7SYQ"] = true,
	["7V-3YZZ-WENP-3PYP"] = true,
	["7V-3ZFQ-N2T2-B7DZ"] = true,
	["7V-43EQ-346S-BGNW"] = true,
	["7V-46DV-KNGW-WFR9"] = true,
	["7V-49ZG-YSAB-RSPP"] = true,
	["7V-4APQ-SMUE-LMKK"] = true,
	["7V-4LAB-5DR5-7CR3"] = true,
	["7V-4MML-BMG5-VEU5"] = true,
	["7V-4P67-EW7K-KPT4"] = true,
	["7V-4R2C-4C5N-WRXA"] = true,
	["7V-4RTF-CTK8-6Z85"] = true,
	["7V-4T8C-6FBB-VTYP"] = true,
	["7V-4UCY-DG4W-AN63"] = true,
	["7V-4UPS-8M4C-ER4G"] = true,
	["7V-4UQS-GVMT-8R4U"] = true,
	["7V-4UR8-S5T6-VQJU"] = true,
	["7V-4YKE-JURU-KAA3"] = true,
	["7V-54SH-KCHP-YU35"] = true,
	["7V-55EC-FWT4-AY72"] = true,
	["7V-569B-GMU7-UUFH"] = true,
	["7V-575B-LGEX-TYYD"] = true,
	["7V-585F-U9LF-SUZ6"] = true,
	["7V-5A5P-G77K-LRKQ"] = true,
	["7V-5AXV-6R8G-7GK4"] = true,
	["7V-5CRM-6NR5-FUGX"] = true,
	["7V-5JKH-UQE2-QS4N"] = true,
	["7V-5PFN-9QXP-FTLD"] = true,
	["7V-5QZR-HHAG-8HME"] = true,
	["7V-5RAR-QJME-DB3E"] = true,
	["7V-5RZU-K8ZT-6VZ6"] = true,
	["7V-5VHZ-XX6W-7FUR"] = true,
	["7V-6BB6-G3LJ-7VP6"] = true,
	["7V-6DFC-MWS8-CV7C"] = true,
	["7V-6EG8-RB9Q-SUWG"] = true,
	["7V-6G2K-ELYY-NB96"] = true,
	["7V-6GRA-GAV7-M72J"] = true,
	["7V-6L84-Q8GA-57QK"] = true,
	["7V-6NXJ-XGWC-JBLH"] = true,
	["7V-6W2L-RLGN-L8QD"] = true,
	["7V-6WGH-9XZM-B6HC"] = true,
	["7V-6XNW-H3NK-MLSY"] = true,
	["7V-72HX-MU7F-KEWU"] = true,
	["7V-77QM-8YY4-JKTW"] = true,
	["7V-78B5-C28T-DE7Q"] = true,
	["7V-78GQ-NWTE-PHXV"] = true,
	["7V-7AS4-LLZ4-ADKJ"] = true,
	["7V-7CM8-JKKT-QA2E"] = true,
	["7V-7DK5-5TEN-NKDZ"] = true,
	["7V-7GMA-M6FJ-RL27"] = true,
	["7V-7H5L-QCLE-VALN"] = true,
	["7V-7HGY-U3X8-BMH4"] = true,
	["7V-7NE7-PQMW-L338"] = true,
	["7V-7QHM-R8FG-2KKK"] = true,
	["7V-7RAT-W2MG-Z8CV"] = true,
	["7V-7YLL-CU8F-WQ9U"] = true,
	["7V-7Z2Z-Y4F7-7E2Y"] = true,
	["7V-832R-JCBK-49AB"] = true,
	["7V-8382-55W4-JNZW"] = true,
	["7V-83MU-HAWM-W9XE"] = true,
	["7V-8ASD-J84N-T6FV"] = true,
	["7V-8EC4-JP5C-5UP3"] = true,
	["7V-8MC5-FZPS-5XKX"] = true,
	["7V-8MRQ-8FD5-STXW"] = true,
	["7V-8P3U-SHN8-PJGJ"] = true,
	["7V-8PGJ-DMZ3-ZT3Q"] = true,
	["7V-8Q9A-BHT9-U5KD"] = true,
	["7V-8RX6-7FKD-JWUY"] = true,
	["7V-8S5T-BJYY-2C4W"] = true,
	["7V-8WMF-U44T-L7AH"] = true,
	["7V-8Y7R-X5BK-6KFX"] = true,
	["7V-93FB-Y3U3-XPYH"] = true,
	["7V-953U-K77Y-PWRQ"] = true,
	["7V-9CH3-XTX3-GJE4"] = true,
	["7V-9EWM-Q357-LH4C"] = true,
	["7V-9EYS-9RR6-N9VJ"] = true,
	["7V-9MVK-CG84-285Y"] = true,
	["7V-9PK5-J5E9-STVR"] = true,
	["7V-9T5D-CDZJ-EGPM"] = true,
	["7V-9TU7-NS7V-4YQK"] = true,
	["7V-A57X-VWXD-Q9WA"] = true,
	["7V-A95H-GRCL-ZMLP"] = true,
	["7V-AA45-3MAR-VBY3"] = true,
	["7V-AATT-VEXE-WUJN"] = true,
	["7V-AEQY-T7TU-88KU"] = true,
	["7V-AEYM-3Z6H-4PBM"] = true,
	["7V-AFHW-VTAS-NBLC"] = true,
	["7V-AGFQ-GWSP-TK4P"] = true,
	["7V-AGUY-U5CX-HMD6"] = true,
	["7V-AGVL-U8MY-JBG4"] = true,
	["7V-AJ3J-8XXD-9YAC"] = true,
	["7V-AJTK-2QV9-H57H"] = true,
	["7V-AKDT-FA6E-U5H8"] = true,
	["7V-AKN2-3X22-NC5E"] = true,
	["7V-ALFT-GS9B-2S5G"] = true,
	["7V-ALY6-TG6L-MZJ5"] = true,
	["7V-AQMC-KD9R-YSV4"] = true,
	["7V-ARNM-R2E4-8D7E"] = true,
	["7V-AS2P-5PFD-3CUP"] = true,
	["7V-ASZX-769Z-GZF9"] = true,
	["7V-AVYD-D7GE-FKB2"] = true,
	["7V-AWXX-NNLC-B3HT"] = true,
	["7V-AZV9-SCWE-UTWJ"] = true,
	["7V-B29V-WQEM-4A7R"] = true,
	["7V-B3CE-HQCE-UM3G"] = true,
	["7V-B3JE-KFUN-CM2C"] = true,
	["7V-B5AR-LPMY-GTLP"] = true,
	["7V-B5B8-VJGC-C7RF"] = true,
	["7V-B6KA-H72B-UV64"] = true,
	["7V-B78R-KWP6-MMH4"] = true,
	["7V-B7SF-FZA6-5ZKB"] = true,
	["7V-B7UT-5L46-NF3T"] = true,
	["7V-BBFZ-FF6H-6UHW"] = true,
	["7V-BD3L-EREH-XBUK"] = true,
	["7V-BFL3-U6JD-TL3J"] = true,
	["7V-BK9D-Z7AX-HTQ8"] = true,
	["7V-BPUZ-345R-57XL"] = true,
	["7V-BQCZ-9LNF-C9C7"] = true,
	["7V-BR8A-B4PV-8BSA"] = true,
	["7V-BRDH-PACD-NQYN"] = true,
	["7V-BS83-6X3M-9RDF"] = true,
	["7V-BT7B-TGZW-E7WY"] = true,
	["7V-BTSE-TFAL-L2BH"] = true,
	["7V-BTXE-JY88-5TB7"] = true,
	["7V-BUF3-FYF7-8PE8"] = true,
	["7V-BVQV-MQ4A-KDSV"] = true,
	["7V-BXRQ-PAC7-32AU"] = true,
	["7V-C7AY-EAP9-CT76"] = true,
	["7V-CBET-WZ8R-XNKF"] = true,
	["7V-CCWN-76XB-W5RU"] = true,
	["7V-CHC8-PZ8T-P5CV"] = true,
	["7V-CSMT-NLLF-3YE6"] = true,
	["7V-CV8L-LSM6-RSPM"] = true,
	["7V-CX4Y-2TQ4-RK24"] = true,
	["7V-D4MF-T4K2-GYX9"] = true,
	["7V-DAEZ-X3AJ-SZVF"] = true,
	["7V-DAJL-3EQX-RSMF"] = true,
	["7V-DBMT-BLWT-VGLP"] = true,
	["7V-DD92-NQS3-4FXJ"] = true,
	["7V-DEJT-KBHG-54RT"] = true,
	["7V-DF64-L3RJ-NKDS"] = true,
	["7V-DGWY-JN3S-MLFB"] = true,
	["7V-DJDN-2U9Q-A9CA"] = true,
	["7V-DSAF-SQZG-DBJP"] = true,
	["7V-DXTW-BBPC-WE5Q"] = true,
	["7V-DYHG-X87B-38TW"] = true,
	["7V-DYPL-N69W-X57W"] = true,
	["7V-E3YS-3T35-96BH"] = true,
	["7V-E56H-ZXH2-CFDB"] = true,
	["7V-E6LS-7ANE-2SDZ"] = true,
	["7V-E74D-KXTN-ACYP"] = true,
	["7V-E9HH-Q2NV-FKET"] = true,
	["7V-EB62-PSAD-3HP3"] = true,
	["7V-EBAX-AM7F-WFZT"] = true,
	["7V-EC9U-E5KT-649J"] = true,
	["7V-EFFL-N78T-ZWNY"] = true,
	["7V-EJNU-WFHX-SMHC"] = true,
	["7V-ELB2-Z9CV-WKRK"] = true,
	["7V-EMGY-YEYY-MPXK"] = true,
	["7V-EQE2-T63N-UP6F"] = true,
	["7V-EVJJ-FNPQ-YJ8Y"] = true,
	["7V-EXPA-TDMQ-BHLX"] = true,
	["7V-EY9C-VADM-YJRH"] = true,
	["7V-EYDM-5D2X-VDN4"] = true,
	["7V-EYHK-343G-R485"] = true,
	["7V-EYRM-3LU8-ZFZS"] = true,
	["7V-F2ZJ-R73H-CTT9"] = true,
	["7V-F7W2-5EQY-NWUP"] = true,
	["7V-F8FL-K5Y8-Y4PX"] = true,
	["7V-F8NK-CCPR-7SM3"] = true,
	["7V-FG5V-CFVU-SB4F"] = true,
	["7V-FNSW-LFP2-KFUH"] = true,
	["7V-FT48-G2JV-LYVV"] = true,
	["7V-FTZR-P3GP-QUL9"] = true,
	["7V-FX58-5LQL-XHJK"] = true,
	["7V-FX9B-QMC2-HYU2"] = true,
	["7V-FZCB-K5M5-98R8"] = true,
	["7V-FZVJ-HYHW-B7HT"] = true,
	["7V-G3GZ-QEDV-MYV7"] = true,
	["7V-G3MC-SH5Q-X4D2"] = true,
	["7V-G63L-Q8FQ-M5TS"] = true,
	["7V-G8W2-XDDY-9RP8"] = true,
	["7V-GCXZ-E2H2-MH65"] = true,
	["7V-GHG5-HMM8-KMY5"] = true,
	["7V-GLL5-5CB3-M2TT"] = true,
	["7V-GNYK-ULP9-JTE9"] = true,
	["7V-GRYC-C6GX-6VA6"] = true,
	["7V-GSS7-KX8E-TD5E"] = true,
	["7V-GUJG-9T3D-WSJC"] = true,
	["7V-GUV9-YYHC-JYFT"] = true,
	["7V-GWZX-AABU-CD9A"] = true,
	["7V-H2QA-G8V2-8NSU"] = true,
	["7V-HDPQ-QKNN-DL54"] = true,
	["7V-HFAB-VAAU-UUP9"] = true,
	["7V-HHM9-KCGE-TSR2"] = true,
	["7V-HKGY-BDUJ-7RLB"] = true,
	["7V-HKUD-8AVF-9ZNQ"] = true,
	["7V-HL4T-CD64-DP27"] = true,
	["7V-HLKD-YQKV-CZ54"] = true,
	["7V-HLVC-LSY6-FN6X"] = true,
	["7V-HNGS-L2AX-J97R"] = true,
	["7V-HQMM-B3XP-7VMM"] = true,
	["7V-HQXV-89HA-FPXE"] = true,
	["7V-HS8W-LE2B-Q6SC"] = true,
	["7V-HT9J-Z295-BD5R"] = true,
	["7V-HVS2-TPRQ-UTNT"] = true,
	["7V-HW7T-MX95-5ZBG"] = true,
	["7V-HZ44-672S-QBNR"] = true,
	["7V-J2TU-FJE8-SMKF"] = true,
	["7V-J4Z3-DVWC-7RX5"] = true,
	["7V-JBNN-F3JP-QH3C"] = true,
	["7V-JCH5-EJWE-G5U4"] = true,
	["7V-JE8A-9NUQ-TRJS"] = true,
	["7V-JL4Q-HQ3G-SZXA"] = true,
	["7V-JMJR-HGZX-H2GJ"] = true,
	["7V-JPGD-S7NW-2ELC"] = true,
	["7V-JRYT-6HWR-MYVN"] = true,
	["7V-JS94-S7XG-FQAM"] = true,
	["7V-JYAB-72WF-66EY"] = true,
	["7V-K3ZJ-SC35-N59W"] = true,
	["7V-K8HQ-RXD5-J4S4"] = true,
	["7V-K9FU-6MKN-3KKM"] = true,
	["7V-K9K9-3GWB-2BH5"] = true,
	["7V-K9UX-DASR-46K6"] = true,
	["7V-KK3F-JA5P-W7DP"] = true,
	["7V-KK3F-U3G8-WA4A"] = true,
	["7V-KL9B-78XG-PWMW"] = true,
	["7V-KLAV-CTG2-48RR"] = true,
	["7V-KMAT-J56J-GTQH"] = true,
	["7V-KQAK-7VX6-H6CB"] = true,
	["7V-KRC8-7WLV-ZXQR"] = true,
	["7V-KU7S-9A7U-TTRD"] = true,
	["7V-KWFS-UMC4-CLAT"] = true,
	["7V-KXPG-CEWG-2CWF"] = true,
	["7V-L3GA-KKUR-ESLC"] = true,
	["7V-L4NP-T9KE-FBF5"] = true,
	["7V-L86Z-WTZC-N9CW"] = true,
	["7V-L8Q3-NQJY-743L"] = true,
	["7V-LFS3-NSZH-R4JL"] = true,
	["7V-LG4C-JAWU-LKYP"] = true,
	["7V-LKUA-9HKF-TD4X"] = true,
	["7V-LL6D-5VHJ-639N"] = true,
	["7V-LMQB-3H6R-LH7B"] = true,
	["7V-LMQJ-MQ63-M98Q"] = true,
	["7V-LSRF-4K4Q-A35H"] = true,
	["7V-LTQX-X3YP-432D"] = true,
	["7V-LVNH-PA45-G3VY"] = true,
	["7V-LWDN-4QU3-KZ39"] = true,
	["7V-LX29-8VA6-U8NG"] = true,
	["7V-LYS9-UMKR-H7DY"] = true,
	["7V-M7QU-9B7M-Z853"] = true,
	["7V-MBB5-DU8P-45VH"] = true,
	["7V-MCAQ-QBS7-MDWX"] = true,
	["7V-MD3K-48AZ-3D7F"] = true,
	["7V-MEHX-YWDM-LV5C"] = true,
	["7V-MFDD-BKB9-3H4P"] = true,
	["7V-MH7R-SGLU-ZALG"] = true,
	["7V-MKUW-2EMH-VRL6"] = true,
	["7V-MLJ9-RS56-X59V"] = true,
	["7V-MMJ5-G4DA-C337"] = true,
	["7V-MRLE-8N95-5YQR"] = true,
	["7V-MRLL-35C4-M6BT"] = true,
	["7V-MVD2-58SD-ESYP"] = true,
	["7V-MWZF-9TV5-UAPA"] = true,
	["7V-N26Q-HRJX-ZDLX"] = true,
	["7V-N4HN-L5SW-N862"] = true,
	["7V-N7N4-MELR-V94B"] = true,
	["7V-NC9V-WXVJ-TPNT"] = true,
	["7V-NDDD-TWCV-9UGF"] = true,
	["7V-NEEJ-UH6X-BRRG"] = true,
	["7V-NF7N-KRG7-B4QF"] = true,
	["7V-NG2Z-M5YG-GJEM"] = true,
	["7V-NGNG-XMFN-3MD7"] = true,
	["7V-NJM4-MKBN-3HYJ"] = true,
	["7V-NMZZ-VJ5K-LFS4"] = true,
	["7V-NPLK-7AHN-KBFJ"] = true,
	["7V-NQLZ-SC9R-Z5TC"] = true,
	["7V-NQWB-SBCH-YU4D"] = true,
	["7V-NQX4-VLKE-263R"] = true,
	["7V-NTB9-CMNJ-UFGQ"] = true,
	["7V-NTC7-KHBS-KQS4"] = true,
	["7V-NW23-UYUR-4NB9"] = true,
	["7V-P38A-75QU-MDBB"] = true,
	["7V-P3TY-GSN2-4H9A"] = true,
	["7V-P42T-4BQQ-B9W3"] = true,
	["7V-P46B-SNZB-AGYQ"] = true,
	["7V-P5GQ-ABN8-JQT2"] = true,
	["7V-P6TD-U6NL-KPGV"] = true,
	["7V-P8ND-42Q5-NNEN"] = true,
	["7V-PEPJ-5B9Q-9EHD"] = true,
	["7V-PFPH-7P2S-SY7M"] = true,
	["7V-PGZF-7AY8-5T5H"] = true,
	["7V-PJUB-9KLQ-R6B6"] = true,
	["7V-PK38-GXA9-QBQQ"] = true,
	["7V-PKBX-UWJC-RLQ4"] = true,
	["7V-PKGL-8YM9-HSMB"] = true,
	["7V-PKHS-5BD3-WFPM"] = true,
	["7V-PKYB-2MJT-E42V"] = true,
	["7V-PR4J-ZYWN-5BXY"] = true,
	["7V-PRGQ-WPMS-TPRV"] = true,
	["7V-PRQE-5XWU-QDRC"] = true,
	["7V-PRTH-KNX4-5H2K"] = true,
	["7V-PT6B-WSTZ-MH2P"] = true,
	["7V-PVFL-USRA-7QE8"] = true,
	["7V-PYNK-74UF-F5PH"] = true,
	["7V-PZU7-AGAU-E9YX"] = true,
	["7V-Q2LG-TXGJ-325U"] = true,
	["7V-Q2PV-DY5F-M3EJ"] = true,
	["7V-Q2V5-Z4ZR-3HYN"] = true,
	["7V-Q3NX-BHJX-R5BA"] = true,
	["7V-Q45S-4D95-AKMW"] = true,
	["7V-Q9F3-YBAD-EZ49"] = true,
	["7V-Q9KR-KMAH-XJ5B"] = true,
	["7V-QB2Y-BK8D-FGWK"] = true,
	["7V-QB3W-DRX4-EYJM"] = true,
	["7V-QBTZ-2JU7-DAS9"] = true,
	["7V-QBYC-RP9C-EDYV"] = true,
	["7V-QCDX-98EH-969R"] = true,
	["7V-QDZQ-HQPU-RT9D"] = true,
	["7V-QG3P-W5FK-F9GD"] = true,
	["7V-QLKE-9EMJ-E2Y9"] = true,
	["7V-QQZQ-SB8S-EWNH"] = true,
	["7V-QV8L-L5BC-658W"] = true,
	["7V-QYAV-B79G-ZPV7"] = true,
	["7V-R2B3-TPUM-CQGL"] = true,
	["7V-R2D8-26JC-GZGV"] = true,
	["7V-R3HK-7E56-VHY6"] = true,
	["7V-R3LT-W8FC-MSGT"] = true,
	["7V-R4JX-SDNF-4CJQ"] = true,
	["7V-R8SD-Y6CE-ETHJ"] = true,
	["7V-RBU2-SWRD-KJSC"] = true,
	["7V-RDDA-MGNK-Q4UN"] = true,
	["7V-RE69-UW6F-63DQ"] = true,
	["7V-REAA-CVJZ-5HMH"] = true,
	["7V-RHDD-M5KL-M5B4"] = true,
	["7V-RN9L-JV4M-LFM7"] = true,
	["7V-RPZT-224M-CBQB"] = true,
	["7V-RSP7-3YHV-UYFZ"] = true,
	["7V-RUKP-VR4C-JY3U"] = true,
	["7V-RURA-MXG3-CZFJ"] = true,
	["7V-RUUG-UNJR-VLBS"] = true,
	["7V-RWQ6-4UUW-Z9VH"] = true,
	["7V-RZ5C-ZYD7-MPU6"] = true,
	["7V-RZWX-F8DT-MV6H"] = true,
	["7V-S2JV-CG2X-EATZ"] = true,
	["7V-S6U8-GUN3-K8DJ"] = true,
	["7V-S8BS-S647-8FLV"] = true,
	["7V-S9DQ-9YCG-ZJ3T"] = true,
	["7V-S9GR-AL43-9SRL"] = true,
	["7V-SFQN-KY8H-9VAW"] = true,
	["7V-SGG8-GU6S-J8KR"] = true,
	["7V-SJ26-MS95-K8U7"] = true,
	["7V-SSTV-9T2A-EN86"] = true,
	["7V-SWVU-RWRE-DMYQ"] = true,
	["7V-T44A-E4LA-2YMS"] = true,
	["7V-T5UN-G4BB-B482"] = true,
	["7V-T6T2-2P5E-5WAT"] = true,
	["7V-T8X4-768F-2Q8U"] = true,
	["7V-TEXH-3ED7-MEY4"] = true,
	["7V-TFXY-56A4-33KS"] = true,
	["7V-TG9G-5AW3-ZAJ9"] = true,
	["7V-THMT-82MF-P2XU"] = true,
	["7V-TQJP-Q7JZ-M2KX"] = true,
	["7V-TR7A-MN8J-LXGR"] = true,
	["7V-TSSG-S4SB-F86Q"] = true,
	["7V-U57U-GGD9-XJVW"] = true,
	["7V-U5XW-W3E7-8QAV"] = true,
	["7V-U756-JM4E-GPCZ"] = true,
	["7V-U79C-HFRP-S483"] = true,
	["7V-U7ZV-ATUU-58UW"] = true,
	["7V-U97S-V99P-JS9C"] = true,
	["7V-UB7A-3SFW-D62K"] = true,
	["7V-UC6U-TG52-6JV8"] = true,
	["7V-UEYW-7UXH-2LNN"] = true,
	["7V-UHF6-QL9V-4W5W"] = true,
	["7V-UNVR-3K8R-7L8L"] = true,
	["7V-UNZS-DD6Z-XAZG"] = true,
	["7V-URCK-5DJ3-M335"] = true,
	["7V-US9V-MZFK-MWC2"] = true,
	["7V-USYJ-ZGQR-T33R"] = true,
	["7V-UUHN-VJ4Q-93KG"] = true,
	["7V-UUNZ-66ZZ-ZYME"] = true,
	["7V-UWZ8-G32G-TK4A"] = true,
	["7V-V2N3-38S2-FZYL"] = true,
	["7V-V47F-6N6F-WDA5"] = true,
	["7V-V4BB-WVRS-RVXQ"] = true,
	["7V-V6NM-Z63F-W9LL"] = true,
	["7V-VCSZ-HE7A-D4V2"] = true,
	["7V-VD8P-LYFY-AHKD"] = true,
	["7V-VEBH-KPRG-XH7V"] = true,
	["7V-VFT6-B53N-78ZW"] = true,
	["7V-VJFS-MAML-JB6S"] = true,
	["7V-VKKQ-2EFH-6MJA"] = true,
	["7V-VKV8-R7KY-A95Y"] = true,
	["7V-VLC6-FA4J-DESD"] = true,
	["7V-VTU6-4W7C-9DVG"] = true,
	["7V-VVVL-LKEK-Z8AF"] = true,
	["7V-VVYQ-P737-NAAD"] = true,
	["7V-VWHC-7TDS-782K"] = true,
	["7V-VYZV-MNDV-JKUD"] = true,
	["7V-W57H-WBJW-UBUS"] = true,
	["7V-W5F2-BX5K-VKY6"] = true,
	["7V-W5TJ-SK7G-M48H"] = true,
	["7V-W6EX-H6PG-YUS4"] = true,
	["7V-W7B9-7XMU-W3B7"] = true,
	["7V-W7UJ-SBGB-WVFT"] = true,
	["7V-W8W6-HW27-9EHU"] = true,
	["7V-W97P-TFHE-URLD"] = true,
	["7V-WEPD-5H2Q-EWA6"] = true,
	["7V-WFT8-LKP4-PGQ8"] = true,
	["7V-WKC4-LSSB-ERFR"] = true,
	["7V-WKMF-TS5D-Q8MK"] = true,
	["7V-WN6R-S7TV-DLDK"] = true,
	["7V-WP84-Q5D7-38AM"] = true,
	["7V-WRKY-FVKP-QL9X"] = true,
	["7V-WT6K-RP7L-Y4E5"] = true,
	["7V-WUDV-9G5S-2AAX"] = true,
	["7V-WVDR-ZSU7-WWS8"] = true,
	["7V-WVZ8-KHLQ-H3R3"] = true,
	["7V-WX2F-4ZN9-9NGA"] = true,
	["7V-WXT9-VEQX-UQU8"] = true,
	["7V-X2CY-HLJY-X7ZT"] = true,
	["7V-X2ZV-RNNX-89WL"] = true,
	["7V-X5UP-9Y4V-TMNW"] = true,
	["7V-X6AP-V5LB-MNTT"] = true,
	["7V-X95F-TFHX-RDZW"] = true,
	["7V-XCF4-GMEP-XKAR"] = true,
	["7V-XGAL-SZXT-LD5G"] = true,
	["7V-XL4F-5FQY-5XV4"] = true,
	["7V-XMPX-WXTQ-HJUY"] = true,
	["7V-XNF3-XSW5-ZT9S"] = true,
	["7V-XPHX-RZRH-HTCM"] = true,
	["7V-XW6A-8Y5P-DWKE"] = true,
	["7V-XWQ9-MKLW-679F"] = true,
	["7V-XXK4-5Q9E-DVSZ"] = true,
	["7V-XYBP-755C-5WP8"] = true,
	["7V-XZ3L-72NU-BN7L"] = true,
	["7V-Y44W-MVEN-49T4"] = true,
	["7V-Y4QN-SGDN-JBKD"] = true,
	["7V-Y4WY-YSUL-ZCQP"] = true,
	["7V-Y9GN-EXJ7-UD78"] = true,
	["7V-Y9P6-9PLF-4VB4"] = true,
	["7V-YAQH-PGH6-XDDB"] = true,
	["7V-YAZ3-CFLJ-NDQ3"] = true,
	["7V-YDS6-FA7B-7DA2"] = true,
	["7V-YF6Z-43L3-CAK6"] = true,
	["7V-YJBC-7RAH-SLUW"] = true,
	["7V-YJHB-8AQP-U2MU"] = true,
	["7V-YJWF-N636-FB3S"] = true,
	["7V-YRUM-CT74-J7LX"] = true,
	["7V-YX7F-PH7H-TYTK"] = true,
	["7V-YZDY-68BY-GQGN"] = true,
	["7V-Z28N-TGB7-WJ52"] = true,
	["7V-Z2RS-C5CP-WUFJ"] = true,
	["7V-Z4C4-Q5MB-73K3"] = true,
	["7V-Z4YX-PPTG-AJPS"] = true,
	["7V-Z8LM-657A-C97H"] = true,
	["7V-ZA6B-5EVM-DXMM"] = true,
	["7V-ZB3L-GU8Q-X5RY"] = true,
	["7V-ZBCG-N37U-DZUM"] = true,
	["7V-ZCC9-EDNF-SN3R"] = true,
	["7V-ZG43-7MH8-UUTL"] = true,
	["7V-ZM8S-R8PJ-VBSH"] = true,
	["7V-ZNLW-EE9X-MUMT"] = true,
	["7V-ZSQD-5VRD-59S7"] = true,
	["7V-ZW9X-242G-TRDR"] = true,
	["7V-ZXMY-SUSV-VDVR"] = true,
	["7V-ZZCM-Q57G-XPSN"] = true,
	["7V-ZZUW-JSJQ-RDX6"] = true,
	["7V-ZZWE-PRB8-V8N6"] = true,
}

local ARQ_KEY = "7VEN_key.txt"

local function keyValida(k)
	k = string.upper((tostring(k or ""):gsub("%s", "")))
	if KEYS[k] then return true, k end
	return false, "Key inválida"
end

local function pedirKey()
	if isfile and readfile and isfile(ARQ_KEY) then
		local ok, v = pcall(readfile, ARQ_KEY)
		if ok and keyValida(v) then return end
	end

	local g = Instance.new("ScreenGui")
	g.Name = "7VEN_KEY"
	g.ResetOnSpawn = false
	g.DisplayOrder = 20
	g.Parent = (gethui and gethui()) or playerGui

	local f = Instance.new("Frame")
	f.Size = UDim2.new(0, 300, 0, 170)
	f.Position = UDim2.new(0.5, -150, 0.5, -85)
	f.BackgroundColor3 = FUNDO
	f.BorderSizePixel = 0
	f.Parent = g
	arredondar(f, 14)
	borda(f, VERMELHO, 0.2)

	local t = texto(f, "7VEN SCRIPT - KEY", 16, VERMELHO, true, true)
	t.Size = UDim2.new(1, 0, 0, 36)

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(1, -32, 0, 34)
	box.Position = UDim2.new(0, 16, 0, 44)
	box.BackgroundColor3 = LINHA_BG
	box.BorderSizePixel = 0
	box.PlaceholderText = "Cole sua key aqui"
	box.PlaceholderColor3 = MUTE
	box.Text = ""
	box.TextColor3 = TEXTO
	box.TextSize = 14
	box.Font = Enum.Font.Gotham
	box.ClearTextOnFocus = false
	box.Parent = f
	arredondar(box, 8)
	borda(box, BORDA, 0.1)

	local msg = texto(f, "Digite a key e toque em ENTRAR", 12, MUTE, false, true)
	msg.Position = UDim2.new(0, 0, 0, 84)
	msg.Size = UDim2.new(1, 0, 0, 18)

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -32, 0, 34)
	btn.Position = UDim2.new(0, 16, 0, 114)
	btn.BackgroundColor3 = VERMELHO
	btn.BorderSizePixel = 0
	btn.Text = "ENTRAR"
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.TextSize = 14
	btn.Font = Enum.Font.GothamBold
	btn.Parent = f
	arredondar(btn, 8)

	local liberado = false
	btn.MouseButton1Click:Connect(function()
		local ok, res = keyValida(box.Text)
		if ok then
			if writefile then pcall(writefile, ARQ_KEY, res) end
			liberado = true
		else
			msg.Text = res
			msg.TextColor3 = VERMELHO
		end
	end)

	repeat task.wait(0.2) until liberado
	g:Destroy()
end

pedirKey()

local gui = Instance.new("ScreenGui")
gui.Name = "7VEN_SCRIPT"
gui.ResetOnSpawn = false
gui.DisplayOrder = 10
gui.Parent = (gethui and gethui()) or playerGui

-- Camada onde o ESP e o círculo do FOV são desenhados (fica atrás do menu)
local overlay = Instance.new("ScreenGui")
overlay.Name = "7VEN_OVERLAY"
overlay.ResetOnSpawn = false
overlay.IgnoreGuiInset = true
overlay.DisplayOrder = 0
overlay.Parent = (gethui and gethui()) or playerGui

------------------------------------------------------------
-- PAINEL
------------------------------------------------------------
local painel = Instance.new("Frame")
painel.Size = UDim2.new(0, 440, 0, 230)
painel.Position = UDim2.new(0.5, -220, 0.5, -115)
painel.BackgroundColor3 = Color3.new(1, 1, 1)
painel.BackgroundTransparency = TRANSP_PAINEL
painel.BorderSizePixel = 0
painel.Parent = gui
arredondar(painel, 14)
arrastar(painel, painel)

-- Degradê: preto em cima, vermelho escuro embaixo
local grad = Instance.new("UIGradient")
grad.Rotation = 90
grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, FUNDO),
	ColorSequenceKeypoint.new(0.45, FUNDO),
	ColorSequenceKeypoint.new(1, VERMELHO_ESCURO),
})
grad.Parent = painel

local titulo = Instance.new("Frame")
titulo.Size = UDim2.new(1, 0, 0, 36)
titulo.BackgroundTransparency = 1
titulo.Parent = painel
arrastar(titulo, painel)
local tt = texto(titulo, "7VEN SCRIPT", 17, VERMELHO, true)
tt.Position = UDim2.new(0, 14, 0, 0)
tt.Size = UDim2.new(1, -28, 1, 0)

local linhaH = Instance.new("Frame")
linhaH.Size = UDim2.new(1, 0, 0, 1)
linhaH.Position = UDim2.new(0, 0, 0, 36)
linhaH.BackgroundColor3 = BORDA
linhaH.BackgroundTransparency = 0.3
linhaH.BorderSizePixel = 0
linhaH.Parent = painel

local linhaV = Instance.new("Frame")
linhaV.Size = UDim2.new(0, 1, 1, -37)
linhaV.Position = UDim2.new(0, 112, 0, 37)
linhaV.BackgroundColor3 = BORDA
linhaV.BackgroundTransparency = 0.3
linhaV.BorderSizePixel = 0
linhaV.Parent = painel

local lateral = Instance.new("Frame")
lateral.Size = UDim2.new(0, 104, 1, -44)
lateral.Position = UDim2.new(0, 4, 0, 40)
lateral.BackgroundTransparency = 1
lateral.BorderSizePixel = 0
lateral.Parent = painel
arrastar(lateral, painel)

local conteudo = Instance.new("Frame")
conteudo.Size = UDim2.new(1, -128, 1, -46)
conteudo.Position = UDim2.new(0, 120, 0, 42)
conteudo.BackgroundTransparency = 1
conteudo.Parent = painel
arrastar(conteudo, painel)

------------------------------------------------------------
-- ABAS (cada página tem título, uma linha de status e uma lista com rolagem)
------------------------------------------------------------
local nomes = { "ESP", "AIM", "MISSÕES", "EMPREGOS", "CRÉDITOS" }
local subtitulos = {
	"Mostra os outros jogadores pelas paredes",
	"Mira que gruda de leve dentro do FOV",
	"Sintonia RP: farm automático",
	"Toque no emprego: pega e liga o farm",
	"Script feito por kikobots",
}
local abas, paginas, listas, subs = {}, {}, {}, {}

local function selecionar(i)
	for j, aba in ipairs(abas) do
		local on = (i == j)
		aba.frame.BackgroundTransparency = on and 0 or 1
		aba.barra.Visible = on
		aba.label.TextColor3 = on and TEXTO or MUTE
		paginas[j].Visible = on
	end
end

for i, nome in ipairs(nomes) do
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1, -8, 0, 30)
	f.Position = UDim2.new(0, 4, 0, (i - 1) * 34)
	f.BackgroundColor3 = LINHA_BG
	f.BorderSizePixel = 0
	f.Parent = lateral
	arredondar(f, 8)
	borda(f, BORDA, 0.2)

	local barra = Instance.new("Frame")
	barra.Size = UDim2.new(0, 3, 1, -12)
	barra.Position = UDim2.new(0, 0, 0, 6)
	barra.BackgroundColor3 = VERMELHO
	barra.BorderSizePixel = 0
	barra.Parent = f

	local l = texto(f, nome, 13, MUTE, true)
	l.Position = UDim2.new(0, 14, 0, 0)
	l.Size = UDim2.new(1, -14, 1, 0)

	abas[i] = { frame = f, barra = barra, label = l }

	local pag = Instance.new("Frame")
	pag.Size = UDim2.new(1, 0, 1, 0)
	pag.BackgroundTransparency = 1
	pag.Visible = false
	pag.Parent = conteudo
	paginas[i] = pag

	local h = texto(pag, nome, 17, TEXTO, true)
	h.Size = UDim2.new(1, 0, 0, 20)

	local sub = texto(pag, subtitulos[i], 11, MUTE, false)
	sub.Position = UDim2.new(0, 0, 0, 20)
	sub.Size = UDim2.new(1, 0, 0, 16)
	sub.TextTruncate = Enum.TextTruncate.AtEnd
	subs[i] = sub

	local lista = Instance.new("ScrollingFrame")
	lista.Position = UDim2.new(0, 0, 0, 42)
	lista.Size = UDim2.new(1, 0, 1, -42)
	lista.BackgroundTransparency = 1
	lista.BorderSizePixel = 0
	lista.ScrollBarThickness = 3
	lista.ScrollBarImageColor3 = VERMELHO
	lista.ScrollingDirection = Enum.ScrollingDirection.Y
	lista.CanvasSize = UDim2.new(0, 0, 0, 0)
	lista.Parent = pag
	listas[i] = lista

	-- toque troca a aba; arrastar a aba move o painel
	arrastar(f, painel, function() selecionar(i) end)
end
selecionar(1)

-- Escreve uma mensagem na linha de status da aba i
local function status(i, msg)
	if subs[i] then subs[i].Text = msg end
end

------------------------------------------------------------
-- COMPONENTES
------------------------------------------------------------
-- Aumenta a área rolável da lista conforme entram linhas
local function registrar(pai, y)
	if pai:IsA("ScrollingFrame") then
		pai.CanvasSize = UDim2.new(0, 0, 0, math.max(pai.CanvasSize.Y.Offset, y + 36))
	end
end

local function novaLinha2(pai, y)
	local linha = Instance.new("Frame")
	linha.Size = UDim2.new(1, 0, 0, 32)
	linha.Position = UDim2.new(0, 0, 0, y)
	linha.BackgroundColor3 = LINHA_BG
	linha.BorderSizePixel = 0
	linha.Parent = pai
	arredondar(linha, 8)
	borda(linha, BORDA, 0.1)
	registrar(pai, y)
	return linha
end

-- Chave liga/desliga
local function criarToggle(pai, nome, y, aoMudar)
	local linha = novaLinha2(pai, y)

	local l = texto(linha, nome, 13, TEXTO, true)
	l.Position = UDim2.new(0, 12, 0, 0)
	l.Size = UDim2.new(1, -70, 1, 0)
	l.TextTruncate = Enum.TextTruncate.AtEnd

	local trilho = Instance.new("Frame")
	trilho.Size = UDim2.new(0, 38, 0, 20)
	trilho.Position = UDim2.new(1, -48, 0.5, -10)
	trilho.BackgroundColor3 = TRILHO_OFF
	trilho.BorderSizePixel = 0
	trilho.Parent = linha
	arredondar(trilho, 10)
	borda(trilho, BORDA, 0)

	local bolinha = Instance.new("Frame")
	bolinha.Size = UDim2.new(0, 14, 0, 14)
	bolinha.Position = UDim2.new(0, 3, 0.5, -7)
	bolinha.BackgroundColor3 = MUTE
	bolinha.BorderSizePixel = 0
	bolinha.Parent = trilho
	arredondar(bolinha, 7)

	local clique = Instance.new("TextButton")
	clique.Size = UDim2.new(1, 0, 1, 0)
	clique.BackgroundTransparency = 1
	clique.Text = ""
	clique.Parent = linha

	local ligado = false
	local function definir(v)
		ligado = v
		local info = TweenInfo.new(0.15)
		TweenService:Create(trilho, info, {
			BackgroundColor3 = ligado and VERMELHO or TRILHO_OFF
		}):Play()
		TweenService:Create(bolinha, info, {
			Position = ligado and UDim2.new(0, 21, 0.5, -7) or UDim2.new(0, 3, 0.5, -7),
			BackgroundColor3 = ligado and Color3.new(1, 1, 1) or MUTE
		}):Play()
		if aoMudar then aoMudar(ligado) end
	end
	clique.MouseButton1Click:Connect(function() definir(not ligado) end)

	return linha, definir
end

-- Botão de toque (nome à esquerda, dica à direita, como "tap to interact")
local function criarBotao(pai, nome, y, dica, aoClicar)
	local linha = novaLinha2(pai, y)

	local l = texto(linha, nome, 13, TEXTO, true)
	l.Position = UDim2.new(0, 12, 0, 0)
	l.Size = UDim2.new(1, -96, 1, 0)
	l.TextTruncate = Enum.TextTruncate.AtEnd

	local d = texto(linha, dica or "", 11, MUTE, false)
	d.Position = UDim2.new(1, -84, 0, 0)
	d.Size = UDim2.new(0, 72, 1, 0)
	d.TextXAlignment = Enum.TextXAlignment.Right

	if aoClicar then
		local clique = Instance.new("TextButton")
		clique.Size = UDim2.new(1, 0, 1, 0)
		clique.BackgroundTransparency = 1
		clique.Text = ""
		clique.Parent = linha
		clique.MouseButton1Click:Connect(function() aoClicar(d) end)
	end

	return linha, d
end

-- Slider (ajuste de valor)
local function criarSlider(pai, nome, y, minimo, maximo, inicial, sufixo, aoMudar)
	local linha = novaLinha2(pai, y)

	local l = texto(linha, nome, 13, TEXTO, true)
	l.Position = UDim2.new(0, 12, 0, 0)
	l.Size = UDim2.new(0, 92, 1, 0)

	local valor = texto(linha, "", 12, MUTE, false)
	valor.Position = UDim2.new(1, -52, 0, 0)
	valor.Size = UDim2.new(0, 44, 1, 0)
	valor.TextXAlignment = Enum.TextXAlignment.Right

	local area = Instance.new("Frame")
	area.Position = UDim2.new(0, 108, 0, 0)
	area.Size = UDim2.new(1, -168, 1, 0)
	area.BackgroundTransparency = 1
	area.Active = true
	area.Parent = linha

	local trilho = Instance.new("Frame")
	trilho.Size = UDim2.new(1, 0, 0, 6)
	trilho.Position = UDim2.new(0, 0, 0.5, -3)
	trilho.BackgroundColor3 = TRILHO_OFF
	trilho.BorderSizePixel = 0
	trilho.Parent = area
	arredondar(trilho, 3)

	local preench = Instance.new("Frame")
	preench.BackgroundColor3 = VERMELHO
	preench.BorderSizePixel = 0
	preench.Size = UDim2.new(0, 0, 1, 0)
	preench.Parent = trilho
	arredondar(preench, 3)

	local bola = Instance.new("Frame")
	bola.Size = UDim2.new(0, 12, 0, 12)
	bola.AnchorPoint = Vector2.new(0.5, 0.5)
	bola.BackgroundColor3 = Color3.new(1, 1, 1)
	bola.BorderSizePixel = 0
	bola.Parent = trilho
	arredondar(bola, 6)

	local function definir(v)
		v = math.clamp(math.floor(v + 0.5), minimo, maximo)
		local rel = (v - minimo) / (maximo - minimo)
		preench.Size = UDim2.new(rel, 0, 1, 0)
		bola.Position = UDim2.new(rel, 0, 0.5, 0)
		valor.Text = v .. sufixo
		if aoMudar then aoMudar(v) end
	end
	definir(inicial)

	local usando = false
	local function pelaPosicao(x)
		local rel = math.clamp((x - trilho.AbsolutePosition.X) / trilho.AbsoluteSize.X, 0, 1)
		definir(minimo + rel * (maximo - minimo))
	end

	area.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			usando = true
			bloqueioArrasto = true
			pelaPosicao(input.Position.X)
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					usando = false
					bloqueioArrasto = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if usando and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			pelaPosicao(input.Position.X)
		end
	end)

	return linha
end

------------------------------------------------------------
-- ESTADO
------------------------------------------------------------
local espEsqueleto, espCaixa, espLinha = false, false, false
local aimAtivo = false
local fovRaio = 120   -- pixels
local aimForca = 30   -- 1 a 100 (quanto maior, mais gruda)
local matarAtivo = false
local matarDist = 60  -- studs

------------------------------------------------------------
-- DESENHO 2D (ESP) E CÍRCULO DO FOV
------------------------------------------------------------
local OSSOS_R15 = {
	{ "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
	{ "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
	{ "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
	{ "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
	{ "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
}
local OSSOS_R6 = {
	{ "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
	{ "Torso", "Left Leg" }, { "Torso", "Right Leg" },
}

local function novaLinha(pai, cor)
	local f = Instance.new("Frame")
	f.AnchorPoint = Vector2.new(0.5, 0.5)
	f.BackgroundColor3 = cor
	f.BorderSizePixel = 0
	f.Visible = false
	f.Parent = pai
	return f
end

local function ligar(f, a, b, espessura)
	local d = b - a
	f.Size = UDim2.fromOffset(d.Magnitude, espessura)
	f.Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2)
	f.Rotation = math.deg(math.atan2(d.Y, d.X))
	f.Visible = true
end

-- Círculo do FOV
local fovCirculo = Instance.new("Frame")
fovCirculo.AnchorPoint = Vector2.new(0.5, 0.5)
fovCirculo.BackgroundTransparency = 1
fovCirculo.BorderSizePixel = 0
fovCirculo.Visible = false
fovCirculo.Parent = overlay
do
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0.5, 0)
	c.Parent = fovCirculo
	local s = Instance.new("UIStroke")
	s.Color = VERMELHO
	s.Thickness = 1.5
	s.Parent = fovCirculo
end

local objetos = {}

local function criarObjetos(plr)
	if plr == meuJogador or objetos[plr] then return end
	local pasta = Instance.new("Folder")
	pasta.Name = plr.Name
	pasta.Parent = overlay

	local o = { pasta = pasta, ossos = {} }
	for i = 1, 14 do
		o.ossos[i] = novaLinha(pasta, VERMELHO) -- esqueleto vermelho
	end
	o.tracer = novaLinha(pasta, VERMELHO)

	local caixa = Instance.new("Frame")
	caixa.BackgroundTransparency = 1
	caixa.BorderSizePixel = 0
	caixa.Visible = false
	caixa.Parent = pasta
	local st = Instance.new("UIStroke")
	st.Color = VERMELHO
	st.Thickness = 1.5
	st.Parent = caixa
	o.caixa = caixa

	local bg = Instance.new("Frame")
	bg.BackgroundColor3 = Color3.new(0, 0, 0)
	bg.BackgroundTransparency = 0.4
	bg.BorderSizePixel = 0
	bg.Visible = false
	bg.Parent = pasta
	o.vidaBg = bg

	local fill = Instance.new("Frame")
	fill.BackgroundColor3 = VERMELHO -- barra de vida vermelha
	fill.BorderSizePixel = 0
	fill.Visible = false
	fill.Parent = pasta
	o.vidaFill = fill

	local vt = Instance.new("TextLabel")
	vt.BackgroundTransparency = 1
	vt.Size = UDim2.fromOffset(60, 12)
	vt.TextSize = 11
	vt.Font = Enum.Font.GothamBold
	vt.TextColor3 = VERMELHO
	vt.TextStrokeTransparency = 0.3
	vt.Visible = false
	vt.Parent = pasta
	o.vidaTxt = vt

	objetos[plr] = o
end

local function removerObjetos(plr)
	local o = objetos[plr]
	if o then
		o.pasta:Destroy()
		objetos[plr] = nil
	end
end

local function ocultar(o)
	for _, f in ipairs(o.ossos) do f.Visible = false end
	o.tracer.Visible = false
	o.caixa.Visible = false
	o.vidaBg.Visible = false
	o.vidaFill.Visible = false
	o.vidaTxt.Visible = false
end

for _, plr in ipairs(Players:GetPlayers()) do criarObjetos(plr) end
Players.PlayerAdded:Connect(criarObjetos)
Players.PlayerRemoving:Connect(removerObjetos)

local function atualizarJogador(cam, vp, plr, o)
	ocultar(o)
	local char = plr.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local head = char and char:FindFirstChild("Head")
	if not (hum and root and head) or hum.Health <= 0 then return end

	-- Esqueleto
	if espEsqueleto then
		local ossos = hum.RigType == Enum.HumanoidRigType.R15 and OSSOS_R15 or OSSOS_R6
		for i, par in ipairs(ossos) do
			local pa, pb = char:FindFirstChild(par[1]), char:FindFirstChild(par[2])
			if pa and pb then
				local va = cam:WorldToViewportPoint(pa.Position)
				local vb = cam:WorldToViewportPoint(pb.Position)
				if va.Z > 0 and vb.Z > 0 then
					ligar(o.ossos[i], Vector2.new(va.X, va.Y), Vector2.new(vb.X, vb.Y), 1.5)
				end
			end
		end
	end

	-- Caixa + vida e linha
	if espCaixa or espLinha then
		local topo = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.8, 0))
		local base = cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
		if topo.Z > 0 and base.Z > 0 then
			local alt = base.Y - topo.Y
			local larg = alt * 0.55
			local cx = (topo.X + base.X) / 2

			if espCaixa and alt > 2 then
				o.caixa.Position = UDim2.fromOffset(cx - larg / 2, topo.Y)
				o.caixa.Size = UDim2.fromOffset(larg, alt)
				o.caixa.Visible = true

				local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
				local bx = cx - larg / 2 - 6
				o.vidaBg.Position = UDim2.fromOffset(bx, topo.Y)
				o.vidaBg.Size = UDim2.fromOffset(3, alt)
				o.vidaBg.Visible = true
				o.vidaFill.Position = UDim2.fromOffset(bx, topo.Y + alt * (1 - pct))
				o.vidaFill.Size = UDim2.fromOffset(3, alt * pct)
				o.vidaFill.Visible = true

				o.vidaTxt.Text = tostring(math.floor(hum.Health))
				o.vidaTxt.Position = UDim2.fromOffset(cx - 30, topo.Y - 14)
				o.vidaTxt.Visible = true
			end

			if espLinha then
				ligar(o.tracer, Vector2.new(vp.X / 2, vp.Y), Vector2.new(cx, base.Y), 1)
			end
		end
	end
end

------------------------------------------------------------
-- LOOP PRINCIPAL (aim + ESP), roda depois da câmera
------------------------------------------------------------
local desenhando = false

RunService:BindToRenderStep("7VEN_LOOP", Enum.RenderPriority.Camera.Value + 1, function()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local centro = Vector2.new(vp.X / 2, vp.Y / 2)

	-- AIM: gruda de leve em quem estiver dentro do FOV
	fovCirculo.Visible = aimAtivo
	if aimAtivo then
		fovCirculo.Size = UDim2.fromOffset(fovRaio * 2, fovRaio * 2)
		fovCirculo.Position = UDim2.fromOffset(centro.X, centro.Y)

		local alvoPos, melhor = nil, fovRaio
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= meuJogador and plr.Character then
				local hum = plr.Character:FindFirstChildOfClass("Humanoid")
				local head = plr.Character:FindFirstChild("Head")
				if hum and head and hum.Health > 0 then
					local p = cam:WorldToViewportPoint(head.Position)
					if p.Z > 0 then
						local dist = (Vector2.new(p.X, p.Y) - centro).Magnitude
						if dist <= melhor then
							melhor = dist
							alvoPos = head.Position
						end
					end
				end
			end
		end

		if alvoPos then
			local alpha = (aimForca / 100) * 0.3
			cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.Position, alvoPos), alpha)
		end
	end

	-- ESP
	if espEsqueleto or espCaixa or espLinha then
		desenhando = true
		for plr, o in pairs(objetos) do
			atualizarJogador(cam, vp, plr, o)
		end
	elseif desenhando then
		desenhando = false
		for _, o in pairs(objetos) do ocultar(o) end
	end
end)

------------------------------------------------------------
-- MOTOR DE AUTOMAÇÃO (Sintonia RP)
-- Procura ProximityPrompts pelo texto/nome, vai até eles e ativa.
-- Precisa de um executor com fireproximityprompt.
------------------------------------------------------------
local copiar = setclipboard or toclipboard

local function raiz()
	local c = meuJogador.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function textoDe(prompt)
	local pai = prompt.Parent
	local avo = pai and pai.Parent
	return string.lower(
		(prompt.ActionText or "") .. " " .. (prompt.ObjectText or "") .. " "
		.. (pai and pai.Name or "") .. " " .. (avo and avo.Name or "")
	)
end

local function nomeDe(prompt)
	local n = prompt.ObjectText
	if not n or n == "" then n = prompt.ActionText end
	if not n or n == "" then n = prompt.Parent and prompt.Parent.Name or "?" end
	return n
end

local function posicaoDe(prompt)
	local p = prompt.Parent
	if not p then return nil end
	if p:IsA("BasePart") then return p.Position end
	if p:IsA("Attachment") then return p.WorldPosition end
	if p:IsA("Model") then return p:GetPivot().Position end
	local parte = p:FindFirstChildWhichIsA("BasePart", true)
	return parte and parte.Position
end

local function acharPrompts(palavras)
	local achados = {}
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("ProximityPrompt") and d.Enabled then
			local t = textoDe(d)
			for _, p in ipairs(palavras) do
				if string.find(t, p, 1, true) then
					table.insert(achados, d)
					break
				end
			end
		end
	end
	return achados
end

-- Anda (sem teleportar) até a posição, seguindo um caminho. true se chegou perto.
local function andarAte(pos, tolerancia, limite)
	local c = meuJogador.Character
	local hum = c and c:FindFirstChildOfClass("Humanoid")
	local r = raiz()
	if not (hum and r) then return false end
	tolerancia = tolerancia or 6
	limite = limite or 60 -- segundos

	local pontos
	local path = PathfindingService:CreatePath({ AgentCanJump = true })
	local ok = pcall(function() path:ComputeAsync(r.Position, pos) end)
	if ok and path.Status == Enum.PathStatus.Success then
		pontos = path:GetWaypoints()
	else
		pontos = { { Position = pos, Action = Enum.PathWaypointAction.Walk } }
	end

	local inicio = os.clock()
	for _, wp in ipairs(pontos) do
		if wp.Action == Enum.PathWaypointAction.Jump then hum.Jump = true end
		hum:MoveTo(wp.Position)
		local t0 = os.clock()
		while true do
			r = raiz()
			if not r or hum.Health <= 0 then return false end
			if (r.Position - pos).Magnitude <= tolerancia then return true end
			if (Vector3.new(r.Position.X, 0, r.Position.Z)
				- Vector3.new(wp.Position.X, 0, wp.Position.Z)).Magnitude < 3 then break end
			if os.clock() - t0 > 4 then hum.Jump = true break end
			if os.clock() - inicio > limite then return false end
			task.wait(0.1)
		end
	end
	r = raiz()
	return r ~= nil and (r.Position - pos).Magnitude <= tolerancia + 4
end

-- Vai ANDANDO até o prompt e ativa. Retorna true se conseguiu.
local function usar(prompt)
	local pos = posicaoDe(prompt)
	if not (pos and fireproximityprompt) then return false end
	local alcance = math.max((prompt.MaxActivationDistance or 10) - 2, 3)
	local r = raiz()
	if r and (r.Position - pos).Magnitude > alcance then
		if not andarAte(pos, alcance) then return false end
	end
	task.wait(0.3)
	pcall(function()
		local hold = prompt.HoldDuration
		if hold and hold > 0 then
			prompt:InputHoldBegin()
			task.wait(hold + 0.1)
			prompt:InputHoldEnd()
		else
			fireproximityprompt(prompt)
		end
	end)
	return true
end

-- Cria um farm automático: pega o emprego, depois ANDA até cada ponto (do mais perto ao mais longe)
local function criarAuto(aba, rotulo, palavras, espera, empregoPalavras)
	local id = 0

	local function maisPerto(lista)
		local r = raiz()
		if r then
			table.sort(lista, function(a, b)
				local pa, pb = posicaoDe(a), posicaoDe(b)
				if not pa then return false end
				if not pb then return true end
				return (pa - r.Position).Magnitude < (pb - r.Position).Magnitude
			end)
		end
		return lista
	end

	local function pegarEmprego()
		if not empregoPalavras then return end
		local ach = maisPerto(acharPrompts(empregoPalavras))
		if #ach == 0 then
			status(aba, rotulo .. ": NPC do emprego não achado")
			return
		end
		status(aba, rotulo .. ": indo pegar o emprego...")
		if usar(ach[1]) then
			status(aba, rotulo .. ": emprego pego")
			task.wait(2)
		else
			status(aba, rotulo .. ": não cheguei no NPC")
		end
	end

	return function(ligado)
		id += 1
		local meu = id
		if not ligado then
			status(aba, subtitulos[aba])
			return
		end
		if not fireproximityprompt then
			status(aba, "Seu executor não tem fireproximityprompt")
			return
		end
		task.spawn(function()
			pegarEmprego()
			while meu == id do
				local lista = acharPrompts(palavras)
				if #lista == 0 then
					status(aba, rotulo .. ": nenhum ponto achado")
					task.wait(2)
					if meu == id then pegarEmprego() end
				else
					maisPerto(lista)
					status(aba, rotulo .. ": " .. #lista .. " ponto(s)")
					for _, pr in ipairs(lista) do
						if meu ~= id then break end
						usar(pr)
						task.wait(espera)
					end
				end
			end
		end)
	end
end

-- Copia para a área de transferência todos os prompts do mapa (ajuda a calibrar)
local function escanear()
	local linhas, n = {}, 0
	for _, d in ipairs(workspace:GetDescendants()) do
		if d:IsA("ProximityPrompt") then
			n += 1
			if n <= 150 then
				table.insert(linhas, string.format("%s | %s | %s", d.ActionText, d.ObjectText, d:GetFullName()))
			end
		end
	end
	local txt = table.concat(linhas, "\n")
	if copiar then
		pcall(copiar, txt)
		status(3, n .. " pontos copiados (cole no chat)")
	else
		print(txt)
		status(3, n .. " pontos no console (F9)")
	end
end

-- Auto revistar quando alguém morre perto de você (ou por você)
local revistarAtivo = false
local PALAVRAS_REVISTAR = { "revist", "frisk", "search", "vasculh" }

local function observar(plr)
	if plr == meuJogador then return end
	local function ligarChar(char)
		local hum = char:WaitForChild("Humanoid", 5)
		if not hum then return end
		hum.Died:Connect(function()
			if not revistarAtivo then return end
			local r = raiz()
			local alvo = char:FindFirstChild("HumanoidRootPart")
			if not (r and alvo) then return end
			local corpo = alvo.Position
			local tag = hum:FindFirstChild("creator")
			local fuiEu = tag and tag.Value == meuJogador
			if not (fuiEu or (corpo - r.Position).Magnitude <= 40) then return end

			task.wait(0.4)
			local melhor, dist = nil, 30
			for _, pr in ipairs(acharPrompts(PALAVRAS_REVISTAR)) do
				local pos = posicaoDe(pr)
				if pos and (pos - corpo).Magnitude < dist then
					dist = (pos - corpo).Magnitude
					melhor = pr
				end
			end
			if melhor and usar(melhor) then
				status(2, "Revistou " .. plr.Name)
			else
				status(2, "Revistar: nada perto do corpo")
			end
		end)
	end
	plr.CharacterAdded:Connect(ligarChar)
	if plr.Character then task.spawn(ligarChar, plr.Character) end
end

for _, plr in ipairs(Players:GetPlayers()) do observar(plr) end
Players.PlayerAdded:Connect(observar)

-- Auto Matar: com uma arma na mão, mira e atira em quem chega perto
local function armaEquipada()
	local c = meuJogador.Character
	return c and c:FindFirstChildOfClass("Tool")
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- vê se dá pra enxergar o alvo (ignora vidro/partes sem colisão)
local function visivel(origem, destino, ch)
	local ign = { meuJogador.Character }
	for _ = 1, 5 do
		rayParams.FilterDescendantsInstances = ign
		local hit = workspace:Raycast(origem, destino - origem, rayParams)
		if not hit or hit.Instance:IsDescendantOf(ch) then return true end
		if hit.Instance.CanCollide == false or hit.Instance.Transparency > 0.9 then
			table.insert(ign, hit.Instance)
		else
			return false
		end
	end
	return false
end

local function atirar(arma)
	pcall(function() arma:Activate() end)
	-- clique simulado só com o menu fechado (senão clicaria no menu)
	if mouse1click and not painel.Visible then pcall(mouse1click) end
end

local ultimaMsg = ""
local function msgMatar(m)
	if m ~= ultimaMsg then
		ultimaMsg = m
		status(2, m)
	end
end

task.spawn(function()
	while true do
		task.wait(0.12)
		if matarAtivo then
			local r, arma, cam = raiz(), armaEquipada(), workspace.CurrentCamera
			if not arma then
				msgMatar("Auto Matar: equipe uma arma")
			elseif r and cam then
				local alvoHead, alvoNome, melhor = nil, nil, matarDist
				for _, plr in ipairs(Players:GetPlayers()) do
					local ch = plr ~= meuJogador and plr.Character
					local hum = ch and ch:FindFirstChildOfClass("Humanoid")
					local head = ch and ch:FindFirstChild("Head")
					local rr = ch and ch:FindFirstChild("HumanoidRootPart")
					if hum and head and rr and hum.Health > 0 then
						local d = (rr.Position - r.Position).Magnitude
						if d <= melhor and visivel(cam.CFrame.Position, head.Position, ch) then
							melhor = d
							alvoHead = head
							alvoNome = plr.Name
						end
					end
				end
				if alvoHead then
					msgMatar("Auto Matar: " .. alvoNome .. " a " .. math.floor(melhor) .. "m")
					cam.CFrame = CFrame.new(cam.CFrame.Position, alvoHead.Position)
					atirar(arma)
				else
					msgMatar("Auto Matar: ligado (" .. arma.Name .. "), sem alvo")
				end
			end
		end
	end
end)

-- Lista de empregos (nível lido do texto do NPC/prompt, quando existir)
local setAuto = {} -- setAuto.roubar(true/false) etc., preenchido na aba MISSÕES
local linhasEmprego = {}

local function nivelDe(prompt)
	local textos = { prompt.ActionText, prompt.ObjectText }
	local p = prompt.Parent
	for _ = 1, 2 do
		if not p or p == workspace or not (p:IsA("Model") or p:IsA("BasePart") or p:IsA("Attachment")) then break end
		table.insert(textos, p.Name)
		for _, d in ipairs(p:GetDescendants()) do
			if d:IsA("TextLabel") or d:IsA("TextButton") then table.insert(textos, d.Text) end
		end
		p = p.Parent
	end
	for _, t in ipairs(textos) do
		local low = string.lower(t or "")
		local n = string.match(low, "n..?vel%s*(%d+)") or string.match(low, "level%s*(%d+)")
			or string.match(low, "lvl%s*(%d+)") or string.match(low, "lv%.?%s*(%d+)")
		if n then return tonumber(n) end
	end
	return nil
end

-- qual farm liga ao pegar cada emprego (se não reconhecer, liga Auto Roubar)
local FARM_POR_EMPREGO = {
	{ { "lixeiro", "garbage", "sanit", "coletor" }, "lixeiro" },
	{ { "ladr", "thief", "criminos" }, "roubar" },
	{ { "entregador", "delivery", "motoboy" }, "entrega" },
	{ { "pescador", "fisherman" }, "pescar" },
	{ { "sucateiro", "scrap", "mecanic" }, "sucata" },
}

local function farmDoEmprego(nome)
	local n = string.lower(nome)
	for _, par in ipairs(FARM_POR_EMPREGO) do
		for _, p in ipairs(par[1]) do
			if string.find(n, p, 1, true) then return par[2] end
		end
	end
	return "roubar"
end

local function pegarEAutomatizar(pr, nome)
	status(4, "Indo: " .. nome)
	task.spawn(function()
		if not usar(pr) then
			status(4, "Não consegui chegar no NPC")
			return
		end
		status(4, "Emprego pego: " .. nome)
		task.wait(2)
		local qual = farmDoEmprego(nome)
		for k, f in pairs(setAuto) do f(k == qual) end
		status(4, "Auto " .. qual .. " ligado")
	end)
end

local function atualizarEmpregos()
	for _, f in ipairs(linhasEmprego) do f:Destroy() end
	linhasEmprego = {}
	listas[4].CanvasSize = UDim2.new(0, 0, 0, 108)

	local itens, vistos = {}, {}
	for _, pr in ipairs(acharPrompts({ "emprego", "job", "trabalh", "contrat" })) do
		local nome = nomeDe(pr)
		if not vistos[nome] then
			vistos[nome] = true
			table.insert(itens, { pr = pr, nome = nome, nivel = nivelDe(pr) })
		end
	end
	table.sort(itens, function(a, b) return (a.nivel or 999) < (b.nivel or 999) end)

	local filtrado = #itens > 0
	if not filtrado then
		-- não achou por palavra: mostra TODOS os pontos de interação, do mais perto ao mais longe
		local r = raiz()
		for _, d in ipairs(workspace:GetDescendants()) do
			if d:IsA("ProximityPrompt") and d.Enabled then
				local nome = nomeDe(d)
				local pos = posicaoDe(d)
				if not vistos[nome] and pos then
					vistos[nome] = true
					table.insert(itens, { pr = d, nome = nome, nivel = nivelDe(d),
						dist = r and (pos - r.Position).Magnitude or 0 })
				end
			end
		end
		table.sort(itens, function(a, b) return a.dist < b.dist end)
	end

	local y, qtd = 72, 0
	for _, it in ipairs(itens) do
		if qtd >= 40 then break end
		qtd += 1
		local dica = it.nivel and ("Lv " .. it.nivel)
			or (it.dist and (math.floor(it.dist) .. "m") or "Lv ?")
		local linha = criarBotao(listas[4], it.nome, y, dica,
			function() pegarEAutomatizar(it.pr, it.nome) end)
		table.insert(linhasEmprego, linha)
		y += 36
	end
	if qtd == 0 then
		status(4, "Nada achado por perto (chegue mais perto do NPC)")
	elseif filtrado then
		status(4, qtd .. " emprego(s) - toque para pegar")
	else
		status(4, "Sem palavra de emprego: mostrando " .. qtd .. " pontos perto")
	end
end

-- Copia textos da tela (menus de emprego) e os pontos do mapa, pra calibrar
local function escanearUI()
	local linhas, n = {}, 0
	for _, d in ipairs(playerGui:GetDescendants()) do
		if (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text ~= "" and #d.Text < 80 then
			local low = string.lower(d.Text)
			if string.find(low, "vel", 1, true) or string.find(low, "level", 1, true)
				or string.find(low, "lvl", 1, true) or string.find(low, "empreg", 1, true)
				or string.find(low, "job", 1, true) or string.find(low, "trabalh", 1, true) then
				n += 1
				if n <= 120 then
					table.insert(linhas, d.Text .. " | " .. d:GetFullName())
				end
			end
		end
	end
	local txt = "UI:\n" .. table.concat(linhas, "\n")
	if copiar then
		pcall(copiar, txt)
		status(4, n .. " textos de UI copiados (cole no chat)")
	else
		print(txt)
		status(4, n .. " textos de UI no console (F9)")
	end
end

------------------------------------------------------------
-- BOTÕES DAS ABAS
------------------------------------------------------------
-- 1) ESP
criarToggle(listas[1], "ESP Esqueleto", 0, function(v) espEsqueleto = v end)
criarToggle(listas[1], "ESP Caixa + Vida", 36, function(v) espCaixa = v end)
criarToggle(listas[1], "ESP Linha", 72, function(v) espLinha = v end)

-- 2) AIM
criarToggle(listas[2], "Aim FOV", 0, function(v) aimAtivo = v end)
criarSlider(listas[2], "Tamanho FOV", 36, 40, 300, fovRaio, "", function(v) fovRaio = v end)
criarSlider(listas[2], "Força", 72, 1, 100, aimForca, "%", function(v) aimForca = v end)
criarToggle(listas[2], "Auto Revistar (ao matar)", 108, function(v)
	revistarAtivo = v
	status(2, v and "Revistar: ligado" or subtitulos[2])
end)
criarToggle(listas[2], "Auto Matar (com arma)", 144, function(v)
	matarAtivo = v
	status(2, v and "Auto Matar: segure uma arma" or subtitulos[2])
end)
criarSlider(listas[2], "Distância", 180, 20, 150, matarDist, "", function(v) matarDist = v end)

-- 3) MISSÕES
local _
_, setAuto.lixeiro = criarToggle(listas[3], "Auto Lixeiro", 0,
	criarAuto(3, "Lixeiro", { "lixo", "lixeira", "trash", "garbage", "coleta" }, 1,
		{ "lixeiro", "garbage", "sanitation", "coletor" }))
_, setAuto.roubar = criarToggle(listas[3], "Auto Roubar", 36,
	criarAuto(3, "Roubar", { "roubar", "roubo", "assalt", "steal", "cofre", "joia" }, 1.5,
		{ "ladr", "thief", "criminos" }))
_, setAuto.entrega = criarToggle(listas[3], "Auto Entrega", 72,
	criarAuto(3, "Entrega", { "entreg", "deliver", "encomenda", "pizza", "pacote" }, 1,
		{ "entregador", "delivery", "motoboy" }))
_, setAuto.pescar = criarToggle(listas[3], "Auto Pescar", 108,
	criarAuto(3, "Pescar", { "pesc", "fish", "vara" }, 2,
		{ "pescador", "fisherman" }))
_, setAuto.sucata = criarToggle(listas[3], "Auto Sucata (peças)", 144,
	criarAuto(3, "Sucata", { "sucata", "scrap", "peça", "peca" }, 1,
		{ "sucateiro", "scrap", "mecanic" }))
criarBotao(listas[3], "Escanear pontos", 180, "copiar", function() escanear() end)

-- 4) EMPREGOS
criarBotao(listas[4], "Atualizar lista", 0, "tocar", function() atualizarEmpregos() end)
criarBotao(listas[4], "Escanear telas (UI)", 36, "copiar", function() escanearUI() end)

-- 5) CRÉDITOS
criarBotao(listas[5], "Criado por", 0, "kikobots")
criarBotao(listas[5], "Discord", 36, "copiar link", function()
	if copiar then
		pcall(copiar, DISCORD)
		status(5, "Link do Discord copiado!")
	else
		status(5, "discord.gg/hC9sUpvfB")
	end
end)

------------------------------------------------------------
-- BOTÃO ABRIR/FECHAR (arrasta sozinho)
------------------------------------------------------------
local botao = Instance.new("Frame")
botao.Size = UDim2.new(0, 40, 0, 40)
botao.Position = UDim2.new(0, 60, 0.5, -20)
botao.BackgroundColor3 = FUNDO
botao.BackgroundTransparency = 0.1
botao.BorderSizePixel = 0
botao.Parent = gui
arredondar(botao, 12)

local gradBotao = Instance.new("UIGradient")
gradBotao.Rotation = 90
gradBotao.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 33)),
	ColorSequenceKeypoint.new(1, VERMELHO_ESCURO),
})
gradBotao.Parent = botao

local bordaBotao = Instance.new("UIStroke")
bordaBotao.Color = VERMELHO
bordaBotao.Thickness = 2
bordaBotao.Transparency = 0.2
bordaBotao.Parent = botao

texto(botao, "7V", 16, Color3.new(1, 1, 1), true, true)

arrastar(botao, botao, function()
	painel.Visible = not painel.Visible
end)

task.defer(atualizarEmpregos)
