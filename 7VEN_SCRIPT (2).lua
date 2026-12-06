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
-- KEYS["key"] = UserId do dono. 0 = key ainda não entregue (não funciona).
-- Para entregar: troque o 0 pelo UserId da pessoa. A key vale só pra essa conta, sem prazo.
------------------------------------------------------------
local KEYS = {
	["7V-2PKA-6HV7-B846"] = 0,
	["7V-32FC-FDHB-DSC5"] = 0,
	["7V-4VQW-ULSQ-LRFQ"] = 0,
	["7V-54V8-DHSX-V8TY"] = 0,
	["7V-57DV-3BEE-TR9A"] = 0,
	["7V-69DX-HUJS-XUXF"] = 0,
	["7V-6W9D-F6LT-V5WW"] = 0,
	["7V-6ZA9-C3BX-83B7"] = 0,
	["7V-9CMD-PTY3-P7V9"] = 0,
	["7V-9MMN-8K2X-5P67"] = 0,
	["7V-9WCN-3AKT-6VVM"] = 0,
	["7V-AGD2-FVZH-TALH"] = 0,
	["7V-CT6H-KX86-RA73"] = 0,
	["7V-D52K-EA8E-8Z8D"] = 0,
	["7V-DCCG-YRVV-MXGD"] = 0,
	["7V-EDP3-VQ2K-NJR6"] = 0,
	["7V-EKE3-A5KU-DSB4"] = 0,
	["7V-ELKT-TKS7-L5NE"] = 0,
	["7V-EPPZ-ACYT-HQF5"] = 0,
	["7V-FH66-KVNN-LKUB"] = 0,
	["7V-FNCR-UBVV-844H"] = 0,
	["7V-G3HG-PKD4-DLMJ"] = 0,
	["7V-GK6R-LKVL-HCFE"] = 0,
	["7V-HCYP-9C36-7ZYW"] = 0,
	["7V-HGLC-Q8ZM-DYE6"] = 0,
	["7V-K3ME-QRPL-M9RH"] = 0,
	["7V-LVMM-ECUL-EPK2"] = 0,
	["7V-MNUU-TWG2-VSH8"] = 0,
	["7V-MP3N-ZZKM-FA88"] = 0,
	["7V-NWD6-2SKP-LGWA"] = 0,
	["7V-NYAE-A8C5-QQ7F"] = 0,
	["7V-NZ5T-U9UH-3YPV"] = 0,
	["7V-P6A2-BYWL-63LY"] = 0,
	["7V-PD4W-UFRB-DK8Q"] = 0,
	["7V-QPAB-6EZD-A9AY"] = 0,
	["7V-QX95-Y6TU-WZPD"] = 0,
	["7V-RX7N-UKXH-556J"] = 0,
	["7V-S6ZQ-67ZS-X38Z"] = 0,
	["7V-SDJS-J68F-YJ8P"] = 0,
	["7V-SNMA-SCWT-5TTT"] = 0,
	["7V-TAEY-RRJQ-JDZF"] = 0,
	["7V-U9GE-6WPZ-KCWK"] = 0,
	["7V-W5RH-L7TV-CLHG"] = 0,
	["7V-WBUJ-9XJ6-LJPD"] = 0,
	["7V-WN83-YQLV-NQAD"] = 0,
	["7V-WYJY-G7CA-B8SB"] = 0,
	["7V-XTSG-TTXW-BFL8"] = 0,
	["7V-XYDP-WE2L-3BYY"] = 0,
	["7V-ZMW9-ZLYB-L8ZM"] = 0,
	["7V-ZQZD-DKUR-LZYL"] = 0,
}

local ARQ_KEY = "7VEN_key.txt"

local function keyValida(k)
	k = string.upper((tostring(k or ""):gsub("%s", "")))
	local dono = KEYS[k]
	if dono == nil then return false, "Key inválida" end
	if dono == 0 then return false, "Key ainda não ativada" end
	if dono ~= meuJogador.UserId then return false, "Key de outra conta" end
	return true, k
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

task.spawn(function()
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	while true do
		task.wait(0.12)
		if matarAtivo then
			local r, arma, cam = raiz(), armaEquipada(), workspace.CurrentCamera
			if r and arma and cam then
				params.FilterDescendantsInstances = { meuJogador.Character }
				local alvoHead, melhor = nil, matarDist
				for _, plr in ipairs(Players:GetPlayers()) do
					local ch = plr ~= meuJogador and plr.Character
					local hum = ch and ch:FindFirstChildOfClass("Humanoid")
					local head = ch and ch:FindFirstChild("Head")
					local rr = ch and ch:FindFirstChild("HumanoidRootPart")
					if hum and head and rr and hum.Health > 0 then
						local d = (rr.Position - r.Position).Magnitude
						if d <= melhor then
							local o = cam.CFrame.Position
							local hit = workspace:Raycast(o, head.Position - o, params)
							if not hit or hit.Instance:IsDescendantOf(ch) then
								melhor = d
								alvoHead = head
							end
						end
					end
				end
				if alvoHead then
					cam.CFrame = CFrame.new(cam.CFrame.Position, alvoHead.Position)
					pcall(function() arma:Activate() end)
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
	listas[4].CanvasSize = UDim2.new(0, 0, 0, 72)

	local itens, vistos = {}, {}
	for _, pr in ipairs(acharPrompts({ "emprego", "job", "trabalh", "contrat" })) do
		local nome = nomeDe(pr)
		if not vistos[nome] then
			vistos[nome] = true
			table.insert(itens, { pr = pr, nome = nome, nivel = nivelDe(pr) })
		end
	end
	table.sort(itens, function(a, b) return (a.nivel or 999) < (b.nivel or 999) end)

	local y, qtd = 36, 0
	for _, it in ipairs(itens) do
		if qtd >= 40 then break end
		qtd += 1
		local linha = criarBotao(listas[4], it.nome, y, it.nivel and ("Lv " .. it.nivel) or "Lv ?",
			function() pegarEAutomatizar(it.pr, it.nome) end)
		table.insert(linhasEmprego, linha)
		y += 36
	end
	status(4, qtd == 0 and "Nenhum emprego carregado por perto" or (qtd .. " emprego(s) - toque para pegar"))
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
