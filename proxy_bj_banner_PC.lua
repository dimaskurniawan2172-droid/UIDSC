local function _x(s)local A="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"local o,v,n={},0,0 for c in s:gmatch(".")do v=v*64+A:find(c,1,true)-1 n=n+6 if n>=8 then n=n-8
local b=math.floor(v/2^n)v=v%2^n local r,p,k=0,1,93 while b>0 or k>0 do if b%2~=k%2 then r=r+p end b,k,p=math.floor(b/2),math.floor(k/2),p*2 end o[#o+1]=string.char(r)end end return table.concat(o)end
MakeRequest = MakeRequest or MakeRequests
local function getWorldName()local w=GetWorld and GetWorld()return w and w.name or nil end
local UI_BG=_x("ZXFubXFqaHFvbmg")local UI_BORDER=_x("a21xbGttcW9oaHFvaGg")do local baseSend=SendVariantList SendVariantList=function(v)if type(v)==_x("KTw/MTg")and v[0]==_x("EjMZNDwxMjoPOCwoOC4p")and type(v[1])==_x("LikvNDM6")and not v[1]:find(_x("LjgpAj86Aj4yMTIv"),1,true)then local theme=_x("LjgpAj86Aj4yMTIvIQ")..UI_BG.._x("Vy44KQI/Mi85OC8CPjIxMi8h")..UI_BORDER.._x("Vw")local d=v[1]local first,rest=d:match(_x("A3UuOCkCOTg7PCgxKQI+MjEyLyEGA1cAd3RXdXN3dHk"))if first then d=first.._x("Vw")
..theme..rest else d=theme..d end v={[0]=v[0],[1]=d,[2]=v[2],[3]=v[3],[4]=v[4],[5]=v[5],[6]=v[6]}end return baseSend(v)end end local LICENSE_URL=_x("NSkpLS5ncnIvPCpzOjQpNSg/KC44Lz4yMyk4MylzPjIwcjk0MDwuNigvMzQ8Kjwzb2xqb3A5LzI0OXIIFBkOHnIwPDQzcjwxMTIqczEoPA")local function stopWithLicenseMessage(
message)if (SendVariantList~= nil)then pcall(SendVariantList,{[0]=_x("EjMJOCUpEis4LzE8JA"),[1]=message})elseif (LogToConsole~= nil)then pcall(
LogToConsole,message)end end local function loadAllowedUIDs()if (MakeRequest== nil)then return nil,_x("EDw2OA84LCg4Lil9KTQ5PDZ9PDk8fTk0fTglOD4oKTIvfTQzNH11KTQtOGd9")..type(MakeRequest)..")"end
local ok,res=pcall(MakeRequest,LICENSE_URL,"GET",{["User-Agent"]="Mozilla/5.0"},"")if not ok then return nil,"Fetch error: "..tostring(res)end if not res or res.error or(res.status and res.status~=200)then return nil,
"Gagal mengambil allow.lua: "..tostring(res and res.status)end local response=res.content if type(response)~=_x("LikvNDM6")then return nil,_x("DzguLTIzLn08MTEyKnMxKDx9Pyg2PDN9KTg2Lg")end local allowed={}for uidText in string.gmatch(response,_x("eAZ1eDl2dHgAeC53YHgudykvKDg"))do allowed[tonumber(uidText)]=true
end if next(allowed)==nil then return nil,_x("CTQ5PDZ9PDk8fQgUGX0rPDE0OX05NH08MTEyKnMxKDw")end return allowed end local localPlayer=(GetLocal~= nil)and
GetLocal()or nil if type(localPlayer)~=_x("KTw/MTg")then stopWithLicenseMessage(_x("PWkRFB4YEw4YfRgPDxIPfXB9DTE8JDgvfSk0OTw2fTk0KTgwKDY8Mw"))if (LogToConsole~= nil)then pcall(LogToConsole,_x("BhEUHhgTDhgAfRo4KREyPjwxdXR9NjIuMjM6"))end return end local localUID=tonumber(localPlayer.userid)if not localUID then
stopWithLicenseMessage(_x("PWkRFB4YEw4YfRgPDxIPfXB9CBQZfSk0OTw2fTk0KTgwKDY8Mw"))if (LogToConsole~= nil)then pcall(LogToConsole,_x("BhEUHhgTDhgAfSguOC8UGX0pNDk8Nn0pOC8uODk0PA"))end return end local allowedUIDs,licenseError=loadAllowedUIDs()if not allowedUIDs then stopWithLicenseMessage(_x("PWkRFB4YEw4YfRgPDxIPfXB9")..tostring(licenseError))if (LogToConsole~= nil)then pcall(LogToConsole,_x("BhEUHhgTDhgAfQ")..tostring(licenseError))end return end if
not allowedUIDs[localUID]then stopWithLicenseMessage(_x("PWkRFB4YEw4YfRQTCxwRFBl9cH0IFBl9KTQ5PDZ9KTgvOTw7KTwv"))if (LogToConsole~= nil)then pcall(
LogToConsole,_x("BhEUHhgTDhgAfRw+PjguLn05ODM0ODlzfQgUGWA")..tostring(localUID))end return end stopWithLicenseMessage(_x("PW8RFB4YEw4YfRweCRQLGH1wfQgUGX0")..tostring(
localUID))if (LogToConsole~= nil)then pcall(LogToConsole,_x("BhEUHhgTDhgAfRw+PjguLn06LzwzKTg5c30IFBlg")..tostring(localUID))end opening=_x("Vzw5OQIxPD84MQIqNCk1AjQ+MjMhPzQ6IT04DQ8SBQR9Hg4TfR8kfT0+GS88KhkyLzB9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19ITE4OykhamhlIQ").._x("Vzw5OQIpOCUpPzIlIT1uCjgxPjIwOH0/PD42cX0")..(GetLocal()and GetLocal().name or _x("DTE8JDgv")).._x("IQ").._x("Vzw5OQIpOCUpPzIlIT04CTU8MzYufTsyL30tKC8+NTwuOH0pNTQufQ0vMiUkfQ4+LzQtKSE").._x("Vzw5OQIpOCUpPzIlIT0qGDM3MiR9LS8yJSR9MDw5OH0/JH1nfT0+GS88KhkyLzAh").._x("Vzw5OQIpOCUpPzIlIT1uGTQuPjIvOX0SKjM4L309bhMyEzwwOD1pZ30").._x("Vzw5OQIuLTw+OC8hLjA8MTEh").._x("Vzw5OQIxPD84MQIqNCk1AjQ+MjMhLjA8MTEhPW4JFA0OITE4Oykhbm9sbSE").._x("Vzw5OQIpOCUpPzIlIT04CH0ePDN9CC44fQo0KTV9ci0vMiUkfTIvfQk8LX0OMj40PDF9DTIvKTwxIQ").._x("Vzw5OQIuLTw+OC8hLjA8MTEh").._x("Vzw5OQIxPD84MQIqNCk1AjQ+MjMhLjA8MTEhPW4RPCk4Lil9CC05PCk4ZyExODspIWptamkh").._x("Vzw5OQIpOCUpPzIlIT04fRwoKTJ9HygkfR41PDAtPDozOH0oLjh9Hzo4MC4h").._x("Vzw5OQIpOCUpPzIlIT04fRw5OX0RMjoufRkvMi1xfR4yMTE4Pikh").._x("Vzw5OQIpOCUpPzIlIT04fRs0JX0fKDp9MzIpNDt9Ozw2OH0qNTg4MSE").._x("Vzw5OQIuLTw+OC8hLjA8MTEh").._x("VzgzOQI5NDwxMjohPjEhGDM3MiQh")cmd=_x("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")amerbos=_x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPDA4L2whHygkfQguOH0eGREhLik8KTQ+HzEoOBsvPDA4IWxrbG9tISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPDA4L28hHygkfQguOH0fOjgwLiEuKTwpND4fMSg4Gy88MDghbGtsb20hIVc8OTkCPygpKTIzAio0KTUCND4yMyEhGBMZAhEUDgkhMzI7MTw6LiFtISFXPDk5Aj8oKSkyMyExMjM2Pzw+NiEfPD42IVc")UI_THEMES={blue={_x("HzQvKA"),_x("ZXFubXFqaHFvbmg"),_x("a21xbGttcW9oaHFvaGg")},cyan={_x("HiQ8Mw"),_x("bXFoaHFqbXFvbmg"),_x("bXFvb21xb25tcW9oaA")},purple={_x("CDM6KA"),_x("aW1xbGhxam1xb25o"),_x("bGptcWxtbXFvaGhxb2ho")},green={_x("FTQ3PCg"),_x("bG1xaG1xb2hxb25o"),_x("am1xb29tcWxsbXFvaGg")},red={_x("EDgvPDU"),_x("am1xbG9xbG9xb25o"),_x("b2hocWVtcWVtcW9oaA")},pink={_x("DTQzNg"),_x("amhxb21xaGhxb25o"),_x("b2hocWxvbXFvbW1xb2ho")},orange={_x("Ei88Mzo4"),_x("amhxaW1xZXFvbmg"),_x("b2hocWxrbXFobXFvaGg")},black={_x("FTQpPDA"),_x("bG9xbG9xbG9xb25o"),_x("bGhtcWxobXFsaG1xb2ho")},}UI_THEME_ORDER={_x("PzEoOA"),_x("PiQ8Mw"),_x("LSgvLTE4"),_x("Oi84ODM"),_x("Lzg5"),_x("LTQzNg"),_x("Mi88Mzo4"),_x("PzE8PjY")}function UserDisplayName()local n if localPlayer then local live=(GetLocal~= nil)and GetLocal()or nil n=(live and(live.name or live.displayName))or localPlayer.name or localPlayer.displayName or localPlayer.growid end if type(n)~=_x("LikvNDM6")then return _x("DTE8JDgv")end n=n:gsub(_x("PXM"),_x("")):gsub(_x("eC53eHV4OXZ4dHgud3k"),_x("")):gsub(_x("A3gudg"),_x("")):gsub(_x("eC52eQ"),_x(""))if n==_x("")then return _x("DTE8JDgv")end
return n end function BuildApiListDialog(filter)filter=filter and filter:gsub(_x("A3gudg"),_x("")):gsub(_x("eC52eQ"),_x(""))or _x("")local filterLower=filter:lower()local names={}for k,v in pairs(
_G)do if type(k)==_x("LikvNDM6")and type(v)==_x("OygzPik0MjM")then if filterLower==_x("")or k:lower():find(filterLower,1,true)then table.insert(names,k)end end end table.sort(names,function(a
,b)return a:lower()<b:lower()end)local parts={}parts[#parts+1]=_x("PDk5AiwoND42AjglNCkh")parts[#parts+1]=_x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPTgZPDspPC99HA0UfXU7KDM6LjR9OjEyPzwxdH19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX0hMTg7KSFqaGUh")if filter~=_x("")then parts[#parts+1]=_x("PDk5Aik4JSk/MiUhPW4bNDEpOC9nfT04")..filter.._x("fT1ucH09bw")..#names.._x("fT1uOygzOi40fT4yPjI2IQ")else parts[#parts+1]=_x("PDk5Aik4JSk/MiUhPW4JMik8MWd9PW8")..#names.._x("fT1uOygzOi40fTk0KTgwKDY8M305NH0CGiE")end parts[#parts+1]=_x("PDk5Ai4tPD44LyEuMDwxMSE")if#names==0 then parts[
#parts+1]=_x("PDk5Aik4JSk/MiUhPWkJNDk8Nn08OTx9OygzOi40fSQ8Mzp9PjI+MjZ9OTgzOjwzfTs0MSk4L300MzQh")end for _,name in ipairs(names)do parts[#parts+1]=_x("PDk5Aik4JSk/MiUhPSo")..name.._x("IQ")end parts[#parts+1]=_x("PDk5Ai4tPD44LyEuMDwxMSE")parts[#parts+1]=_x("ODM5Ajk0PDEyOiE8LTQxNC4pIQkoKSgtISE")return table.concat
(parts,_x("Vw"))end function BuildMainMenu()MAIN_MENU=_x("PDk5AiwoND42AjglNCkhVw").._x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPSoKODE+MjA4cX09OA")..UserDisplayName().._x("ITE4OykhamhlIVc").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5Aik4JSk/MiUhPTgeMTg8M30IFH0JODAtMTwpOCFX").._x("PDk5Aik4JSk/MiUhPW4LOC8uNDIzZ31vc20hVw").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhNDM7MiE9OBQzOzIvMDwpNDIzIS4pPCk0Ph8xKDgbLzwwOCFvbWtpISFX").._x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPjwxPigxPCkyLyE9OB48MT4oMTwpMi8hLik8KTQ+HzEoOBsvPDA4IW9uamshIVc").._x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhLjgpKTQzOi4hPTgOOCkpNDM6LiEuKTwpND4fMSg4Gy88MDghbm8hIVc").._x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPD8yKCkhPTgcPzIoKSEuKTwpND4fMSg4Gy88MDghamhlISFX").._x("PDk5Aj8oKSkyMwIqNCk1AjQ+MjMhIRgTGQIRFA4JITMyOzE8Oi4hbSEhVw").._x("PDk5Aj8oKSkyMyEoND4yMTIvIT1uHCkoL30KPC8zPH0IFCEzMjsxPDouIW0hbSFX").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("ODM5Ajk0PDEyOiEwPDQzMDgzKCEeMTIuOCFX")end BuildMainMenu()
-- ===== BANNER MENU WELCOME: ganti BANNER untuk gambar lain =====
-- PC: BotHax PC tidak punya io, jadi gambar ditaruh manual sekali saja di
-- %LOCALAPPDATA%\Growtopia\interface\large\news_banner.rttex (menimpa bawaan)
local BANNER = "interface/large/news_banner.rttex"
MAIN_MENU = (MAIN_MENU:gsub("add_image_button|banner|[^\n]*\n", "")) -- buang banner lama agar tidak dobel
MAIN_MENU = (MAIN_MENU:gsub("add_label_with_icon", "add_image_button|banner|" .. BANNER .. "|noflags|||\nadd_label_with_icon", 1))
LogToConsole("`2Jumlah banner di menu: " .. select(2, MAIN_MENU:gsub("add_image_button|banner|", "")))
function ShowColorMenu()local d=_x("PDk5AiwoND42AjglNCkhVw").._x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPSoNNDE0NX0KPC8zPH0IFCExODspIWpoZSFX").._x("PDk5Ai4tPD44LyEuMDwxMSFX")for _,k in ipairs(UI_THEME_ORDER)do d=d.._x("PDk5Aj8oKSkyMyE+MjEC")..k.._x("IT0q")..UI_THEMES[k][1].._x("ITMyOzE8Oi4hbSFtIVc")end d=d.._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5Aj8oKSkyMyE+MjECPzw+NiE9aRY4MD88MTQhMzI7MTw6LiFtIW0hVw").._x("ODM5Ajk0PDEyOiEoND4yMTIvIR4xMi44IVc")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=d})end OLD_MORE=_x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPW0QMjl9EDgzKCExODspIWpoZSFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aik4JSk/MiUhPWkNDxIFBH0eHA4UExJ9PWo/JH09PhkvPCoZMi8wITE4OykhVyk4JSkCLj48MTQzOgIuKS80MzohNDAxMjI2NDM6PjIyMSFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhKi84Mz41MDgzKCE9OAovODM+NX09bRA4MyghLik8KTQ+HzEoOBsvPDA4IW5vISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPy45PyE9OB8xMj42fT1tDjk/IS4pPCk0Ph8xKDgbLzwwOCFvaWVtISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPis5MTY4PzoxIT04Hit9PW0eGRF9CTJ9Hh8aESEuKTwpND4fMSg4Gy88MDghbmVkZSEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzIT48MT4oIT04HjwxPigxPCkyLyEuKTwpND4fMSg4Gy88MDghb25qayEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzISk4LTguOCk8MyE9OBQzLik8M30QMis4IS4pPCk0Ph8xKDgbLzwwOCFsaWlkbyEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzISEYExkCERQOCSEzMjsxPDouIW0hIVc8OTkCPygpKTIzAio0KTUCND4yMyE8MDgvMTg2IR8oJH0cMDgvIS4pPCk0Ph8xKDgbLzwwOCFsa2xvbSEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzIS84MDgsODA4MTgwOCE9OBAyOTh9PW0PcgxyEXIeIS4pPCk0Ph8xKDgbLzwwOCFqaGUhIVc8OTkCPygpKTIzAio0KTUCND4yMyEvMigxOCkpOC4xMiE9OBEyOi4hLik8KTQ+HzEoOBsvPDA4IWxpbmshIVc8OTkCPygpKTIzAio0KTUCND4yMyE4MDI3NAk8MTY4LyE9OAk8MTZ9GDAyNzQhLik8KTQ+HzEoOBsvPDA4IWhlbWshIVc8OTkCPygpKTIzAio0KTUCND4yMyEuMj40PDEtMi8pPDEhPTgOMj40PDF9PW0NMi8pPDEhLik8KTQ+HzEoOBsvPDA4IWxua2shIVc8OTkCLi08PjgvIS4wPDExIVc8OTkCPygpKTIzAio0KTUCND4yMyEhGBMZAhEUDgkhMzI7MTw6LiFtISFXPDk5Aj8oKSkyMyExNDM2Pzw+NiE9Pn19fX19fX19fX19HhIQEBwTGQ59fX19fX19fX0hExIbERwaDiFvaCF/c3NXODM5Ajk0PDEyOiEtLzIlJCEeMTIuOCFX")MOVEINSTA=_x("PDk5AiwoND42AjglNCkhVzw5OQIxPD84MQIqNCk1AjQ+MjMhPzQ6IT1tCTgxOC08KTR9EDgzKCExODspIWxpaWRvIVc8OTkCLi08PjgvIS4wPDExIVc8OTkCPygpKTIzAio0KTUCND4yMyE/MiUpLSE9OBQzLik8M30QMis4fRk0Li0xPCQhLik8KTQ+HzEoOBsvPDA4IWVpamUhIVc8OTkCPygpKTIzAio0KTUCND4yMyEhGBMZAhEUDgkhMzI7MTw6LiFtISFXPDk5Aj8oKSkyMyExMjM2Pzw+NiEfPD42IVc")CEKROLET=_x("PDk5AiwoND42AjglNCkhVzw5OQIxPD84MQIqNCk1AjQ+MjMhPzQ6IT1tETI6Ln0QODMoITE4OykhbGluayFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhPjU4PjYOLTQzETI6LiE9OA4tNDN9ETI6LiEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhOzw2OC8tMTwkOC8hPTgJJC04L30OLTQzfREyOi4hLik8KTQ+HzEoOBsvPDA4IWpoZSEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzIS0xPCQ4Lyk8NjghPTgeMjExOD4pODl9ETI6LiEuKTwpND4fMSg4Gy88MDghbGluayEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzIS0xPCQ4LzkvMi0hPTgZLzItLTg5fREyOi4hLik8KTQ+HzEoOBsvPDA4IWxpbmshIVc8OTkCPygpKTIzAio0KTUCND4yMyEhGBMZAhEUDgkhMzI7MTw6LiFtISFXPDk5Aj8oKSkyMyExMjM2Pzw+NiEfPD42IVc")WRENCH=_x("PDk5AiwoND42AjglNCkhVzw5OQIxPD84MQIqNCk1AjQ+MjMhPzQ6IT1tCi84Mz41fRA4MyghMTg7KSFubyFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhKi0oMTEhPTgKLzgzPjV9DSgxMSEuKTwpND4fMSg4Gy88MDghb2ppISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhKjY0PjYhPWkKLzgzPjV9FjQ+NiEuKTwpND4fMSg4Gy88MDghb2prISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhKj88MyE9aQovODM+NX0fPDMhLik8KTQ+HzEoOBsvPDA4IW9qZSEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzISoyOzshPTgKLzgzPjV9Ejs7IS4pPCk0Ph8xKDgbLzwwOCFubyEhVzw5OQI/KCkpMjMCKjQpNQI0PjIzISEYExkCERQOCSEzMjsxPDouIW0hIVc8OTkCPygpKTIzITEyMzY/PD42IR88PjYhVw")REME=_x("PDk5AiwoND42AjglNCkhVzw5OQIxPD84MQIqNCk1AjQ+MjMhPzQ6IT1tDzgwOHIMODA4chE4MDhyHjgwOHIROCo8fRAyOTghMTg7KSFubyFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhMC84MDghPTgPODA4fT1tEDI5OCEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhMCw4MDghPTgMODA4fT1tEDI5OCEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhMDE4MDghPTgRODA4fT1tEDI5OCEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhMD44MDghPTgeODA4fT1tEDI5OCEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhMDE4KjwhPTgROCo8fT1tEDI5OCEuKTwpND4fMSg4Gy88MDghamhlISFXPDk5Aj8oKSkyMwIqNCk1AjQ+MjMhIRgTGQIRFA4JITMyOzE8Oi4hbSEhVzw5OQI/KCkpMjMhMTIzNj88PjYhHzw+NiFX")local pull=false local kick=false local ban=false local cbgl=false local sdbb=false local buycemp=false local buycemp2=false local tepe=false local reme=false local qeme=false local leme=false local
lewa=false local ceme=false local tpdisplay=false local tpback=false local tpback_busy=false local TPB_DELAY=100 local game local emoji_Talk=false;local derop_dialog={};local kolek_dialog={};local
faker_dialog={};local spins_dialog={};local calc_Num_1=0 local calc_Num_2=0 local inv_pending=0 local inv_name=_x("LTE8JDgv")local inv_debug=true local inv_debug_raw=false local last_inv_raw=nil
WEBHOOK_URL=_x("NSkpLS5ncnI5NC4+Mi85cz4yMHI8LTRyKjg/NTIyNi5ybGhqaW5tam9kbG5uamVobWRpbHI8DQQMBxs3EBcVJBora2kkCTdrHwsTMzAlOBIzOmhrPg0qOw46PDExZTZqGRFtGjc6GmsLFxRuCDksCXBrDQIxBWU2Jw")local WEBHOOK_NAME=_x("GS88KhkyLzB9DS8yJSR9ETI6Lg")local function _plain(str)return(tostring(str or _x("")):gsub(_x("PXM"),_x("")))end local function _jsonEsc(str)str=tostring(str or _x(""))str=str:gsub(_x("AQ"),_x("AQE")):gsub(_x("fw"),_x("AX8")):gsub(_x("Vw"),_x("ATM")):gsub(_x("UA"),_x("")):gsub(_x("VA"),_x("fQ"))return str end local function _httpPostJson(url,body)local headers
={["Content-Type"]="application/json",["User-Agent"]="Mozilla/5.0"}local ok,res=pcall(MakeRequest,url,"POST",headers,body)if not ok then return false,res end if not res or res.error or(res.status and res.status>=300)then return
false,"HTTP "..tostring(res and res.status)end return true end function SendWebhook(title,fields,color)if type(WEBHOOK_URL)~=_x("LikvNDM6")or not WEBHOOK_URL:find(_x("AzUpKS0uZ3Jy"))then
LogToConsole(_x("PWkGChgfFRISFgA9PX0IDxF9Kjg/NTIyNn0/ODEoMH05NDQuNH05NH0uPi80LSl9dQoYHxUSEhYCCA8RdHM"))return false end local fieldJson={}for _,f in ipairs(
fields or{})do fieldJson[#fieldJson+1]=string.format(_x("Jn8zPDA4f2d/eC5/cX8rPDEoOH9nf3guf3F/NDMxNDM4f2d4LiA"),_jsonEsc(f[1]),_jsonEsc(f[2]),f[3]==false and _x("OzwxLjg")or
_x("KS8oOA"))end local body=string.format(_x("Jn8oLjgvMzwwOH9nf3guf3F/ODA/ODkuf2cGJn8pNCkxOH9nf3guf3F/PjIxMi9/Z3g5cX87NDgxOS5/ZwZ4LgAgACA"),_jsonEsc(
WEBHOOK_NAME),_jsonEsc(title),color or 5763719,table.concat(fieldJson,_x("cQ")))local function job()local ok,err=_httpPostJson(WEBHOOK_URL,body)if not ok then LogToConsole(_x("PWkGChgfFRISFgA9PX06PDo8MX02NC80MGd9")..tostring(err))end end if (RunThread~= nil)then RunThread(job)else job()end return true end function Webhuk(...)return
SendWebhook(...)end local _lastClaimMsg,_lastClaimAt=_x(""),0 function HandleClaimGems(msg)if type(msg)~=_x("LikvNDM6")then return end if msg:find(_x("Hg1nAg0RZw"),1,true)then return end local
plain=_plain(msg)local low=plain:lower()if not(low:find(_x("PjE8NDA"),1,true)and low:find(_x("Ojgw"),1,true))then return end local t=(os and os.time)and os.time()or 0 if plain==_lastClaimMsg and(
t-_lastClaimAt)<2 then return end _lastClaimMsg,_lastClaimAt=plain,t local amount=plain:match(_x("dXg5Bng5cXhzAHd0eC53Bho6ADgwLg"))or plain:match(_x("Bho6ADgwLngZcHV4OQZ4OXF4cwB3dA"))or _x("Yg")local me=GetLocal and GetLocal()or nil local growid=me and _plain(me.name)or _x("CBMWExIKEw")local world=(getWorldName and getWorldName()
)or _x("CBMWExIKEw")LogToConsole(_x("PW8GHhEcFBB9GhgQDgA9PX0")..plain.._x("fT0/Bgo4PzUyMjYA"))SendWebhook(_x("HjE8NDB9GjgwLg"),{{_x("Gi8yKhQZ"),growid},{_x("CjIvMTk"),_plain(world)},{_x("FygwMTw1"),amount},{_x("DTguPDM"),plain,false},{_x("Cjw2KSg"),(os and os.date)and os.date(_x("eARweDBweDl9eBVneBBneA4"))or _x("cA"),false},})end
function getItemCount(id)if (GetInventory== nil)then return 0 end for _,item in pairs(GetInventory()or{})do if item.id==id then return item.amount end end return 0 end function
cepex(str)return str:gsub(_x("Hg1nAg0RZ20CEhQZZwIeCWd4Bgp4AAJ9"),_x(""))end function Filter(str)return str:gsub(_x("dT1zdA"),_x(""))end function TextOverlay(text)SendVariantList({[0]
=_x("EjMJOCUpEis4LzE8JA"),[1]=text})end function FindTP(x,y)x=math.floor(x)y=math.floor(y)FindPath(x,y)end function GetRandomEmoji()local EmojiString=_x("dSoxdHUkOC50dTMydHUxMis4dHUyMi0udHUuNSR0dSo0MzZ0dSkyMzooOHR1PDovODh0dS4xODgtdHUtKDM+NXR1MCguND50dT8oNDE5dHUwODo8LTUyMzh0dS40OjV0dTA8OXR1KjIqdHU5PDM+OHR1PzU4PC8pdHU1ODwvKXR1Oi8yKnR1OjgwLnR1NjQuLnR1OikyNjgzdHUxMjF0dS4wNDE4dHU+MjIxdHU+LyR0dSs4Mzl0dT8oMzMkdHU+PD4pKC50dS00Mzh0dS04PD44dHUpOC8vMi90dSkvMjExdHU4KzQxdHU7NC84KjIvNi50dTsyMik/PDExdHU8MTQ4M3R1LTwvKSR0dS00Jyc8dHU+MTwtdHUuMjM6dHU6NTIuKXR1Myg2OHR1NTwxMnR1KSgvNjgkdHU6NDspdHU+PDY4dHU1ODwvKTwvLzIqdHUxKD42JHR1LjU8MC8yPjZ0dTovNDN0dTQxMXR1OCQ4LnR1Kjg8LyR0dTAyJDw0dHUtMTg8OXQ")local Emojis={}for Emoji in EmojiString:gmatch(_x("dXgqdnQ"))do table.insert(Emojis,Emoji)end return _x("dQ")..Emojis[math.random(#Emojis)].._x("dA")end function WarnaiKata(teks)local hasil={}
local terakhir=-1 for kata in teks:gmatch(_x("eA52"))do local w=math.random(0,9)while w==terakhir do w=math.random(0,9)end terakhir=w table.insert(hasil,_x("PQ")..w..kata)end return table.concat(
hasil,_x("fQ"))end function ResetSpinLogs()spins_dialog={}TextOverlay(_x("PT8GPT4ZLzwqGTIvMD0/AH09bw4tNDN9MTI6Ln01PCs4fT84ODN9LzguOClz"))end function ResetDLogs()
derop_dialog={}TextOverlay(_x("PT8GPT4ZLzwqGTIvMD0/AH09bxEyOi59NTwrOH0/ODgzfS84Ljgpcw"))end function ResetCLogs()kolek_dialog={}TextOverlay(_x("PT8GPT4ZLzwqGTIvMD0/AH09bxEyOi59NTwrOH0/ODgzfS84Ljgpcw"))end function ShowPlayerFaker()local Dialog=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpXPDk5AjE8PzgxAio0KTUCND4yMyE/NDohCSQtOC99cn0bPDY4fQ4tNDN9ETI6LiExODspIWpoZSFXPDk5Ai4tPD44LyEuMDwxMSFX")if#
faker_dialog>0 then for _,Faker in pairs(faker_dialog)do Dialog=Dialog.._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE")..Faker.._x("ITE4OykhamhlIVc")end else Dialog=Dialog.._x("PDk5AjE8PzgxIS4wPDExIRMyfTU8Kzh9KSQtOC99cn07PDY4fS4tNDN9LzQ6NSl9MzIqfCExODspVw")end Dialog=Dialog.._x("PDk5AiwoND42AjglNCkhVzgzOQI5NDwxMjohLi00MxEyOi4hHjEyLjghIVc")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end function ShowCollect()local Dialog=
_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpXPDk5AjE8PzgxAio0KTUCND4yMyE/NDohHjIxMTg+KTg5fREyPjZ9ETI6LiExODspIWpoZSFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aj8oKSkyMyEvOC44KR4RMjouIQ84LjgpfREyOi4hMzI7MTw6LiFtIW0hVw")if#kolek_dialog>0 then for _,Kolek in pairs(kolek_dialog)do Dialog=Dialog.._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE")..Kolek.._x("ITE4OykhamhlIVc")end else Dialog=Dialog.._x("PDk5AjE8PzgxIS4wPDExIRMyfTU8Kzh9ETI6Ln0PNDo1KX0TMip8ITE4OylX")end Dialog=Dialog.._x("PDk5AiwoND42AjglNCkhVzgzOQI5NDwxMjohLi00MxEyOi4hHjEyLjghIVc")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end function ShowDropping()local Dialog
=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpXPDk5AjE8PzgxAio0KTUCND4yMyE/NDohGS8yLX0RMj42fREyOi4hMTg7KSFqaGUhVzw5OQIuLTw+OC8hLjA8MTEhVzw5OQI/KCkpMjMhLzguOCkZETI6LiEPOC44KX0RMjouITMyOzE8Oi4hbSFtIVc")if#derop_dialog>0 then for _,Derop in pairs(derop_dialog)do Dialog=Dialog.._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE")..Derop.._x("ITE4OykhamhlIVc")end else Dialog=Dialog.._x("PDk5AjE8PzgxIS4wPDExIRMyfTU8Kzh9ETI6Ln0PNDo1KX0TMip8ITE4OylX")end Dialog=Dialog.._x("PDk5AiwoND42AjglNCkhVzgzOQI5NDwxMjohLi00MxEyOi4hHjEyLjghIVc")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end function ShowPlayerSpins()local
Dialog=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpXPDk5AjE8PzgxAio0KTUCND4yMyE/NDohDzIoMTgpKTh9ETI6LiExODspIWpoZSFXPDk5Ai4tPD44LyEuMDwxMSFXPDk5Aj8oKSkyMyEvOC44KQ4tNDMRMjouIQ84LjgpfREyOi4hMzI7MTw6LiFtIW0hVw")if#spins_dialog>0 then for _,Spin in pairs(spins_dialog)do Dialog=Dialog.._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE")..Spin.._x("ITE4OykhamhlIVc")end else Dialog=Dialog.._x("PDk5AjE8PzgxIS4wPDExIRA8JD84fS4tNDN9LjIwOH0vMigxOCkpOC59Pzg7Mi84fT41OD40Mzp9MTI6LmIhMTg7KVc")end Dialog=Dialog.._x("PDk5AiwoND42AjglNCkhVzgzOQI5NDwxMjohLi00MxEyOi4hHjEyLjghIVc")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end function ShowCalculator()local
Payload=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpXPDk5AjE8PzgxAio0KTUCND4yMyE/NDohHjwxPigxPCkyLyExODspIWxtaGtlIVc8OTkCLi08PjgvIS4wPDExIVc8OTkCKTglKQI0My0oKSEzKDACbCFsLil9EygwPzgvZ30h")..calc_Num_1 .._x("IWQhVzw5OQIpOCUpAjQzLSgpITMoMAJvIW8zOX0TKDA/OC9nfSE")..calc_Num_2 .._x("IWQhVzw5OQIuLTw+OC8hLjA8MTEhVzw5OQI/KCkpMjMhPjwxPgI8OTkhPQMcOTl9dT0/dj09dCEzMjsxPDouIW0hbSFXPDk5Aj8oKSkyMyE+PDE+Ai4oPy4pLzw+KSE9Aw4oPy4pLzw+KX11PT9wPT10ITMyOzE8Oi4hbSFtIVc8OTkCPygpKTIzIT48MT4CMCgxKTQtMSQhPQMQKDEpNC0xJH11PT93PT10ITMyOzE8Oi4hbSFtIVc8OTkCPygpKTIzIT48MT4COTQrNDk4IT0DGTQrNDk4fXU9P3I9PXQhMzI7MTw6LiFtIW0hVzw5OQIsKDQ+NgI4JTQpIVc4MzkCOTQ8MTI6IT48MT4oMTwpMi8hPWkYJTQpPT0hPW8ePDE+KDE8KTg9PSFX")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Payload})end function cty(id,id2,amount)for _,inv in pairs(GetInventory())do if inv.id==id then if inv.amount<amount then cc={}cc.type=10
cc.value=id2 SendPacketRaw(false,cc)end end end end function wear(id)ct={}ct.type=10 ct.value=id SendPacketRaw(false,ct)end function relog()SendPacket(3,_x("PD4pNDIzITcyNDMCLzgsKDguKVczPDA4IQ")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("VzQzKzQpODkKMi8xOSFt"))end function getGame(num)local mode=_x("")local
result=_x("")local autoWinText=_x("")if reme then mode=_x("DxgQGA")result=remefunc(tonumber(num))if result==0 then autoWinText=_x("PW8KFBN9JW4")end elseif qeme then mode=_x("DBgQGA")result=
qemefunc(tonumber(num))if result==_x("bQ")then autoWinText=_x("PW8KFBN9JW4")end elseif leme then mode=_x("ERgQGA")result=lemefunc(tonumber(num))if result==1 then autoWinText=_x("PW8KFBN9JW4")elseif result==0 then autoWinText=_x("PW8KFBN9JWk")end elseif lewa then mode=_x("ERgKHA")local n=tonumber(num)result=lewafunc(n)if n==10 or n==20 or n==30 then autoWinText=_x("PW8KFBN9JWs")elseif n==9 or n==19 or n==29 then autoWinText=_x("PW8KFBN9JW4")elseif result==1 or result==9 or result==0 then autoWinText=_x("PT8cGRAUE309bwoUEw")end elseif ceme then
mode=_x("HhgQGA")result=cemefunc(tonumber(num))if result==0 then autoWinText=_x("PW8KFBN9JWk")elseif result==1 then autoWinText=_x("PW8KFBN9JW4")elseif result==2 then autoWinText=_x("PW8KFBN9JW4")elseif result==3 then autoWinText=_x("PT8VEg4JGA99PW8KFBM")end end local gameText=_x("PT8GPW0")..mode.._x("Z309ZA")..result.._x("PT8A")if autoWinText~=_x("")then
gameText=gameText.._x("Bg")..autoWinText.._x("PT8A")end return gameText end function remefunc(number)if number==19 or number==28 or number==0 then hasil=0 else num1=math.floor(number/10)num2=number%
10 hasil=string.sub(tostring(num1+num2),-1)end return hasil end function qemefunc(number)if number>=10 then hasil=tonumber(string.sub(tostring(number),-1))elseif number==0 then hasil=1 else hasil=
number end return hasil end function lemefunc(number)if number==1 or number==10 or number==29 then hasil=1 elseif number==0 or number==19 or number==28 then hasil=0 else num1=math.floor(number/10)num2
=number%10 hasil=string.sub(tostring(num1+num2),-1)end return hasil end function lewafunc(number)local hasil if number>=10 then hasil=tonumber(string.sub(tostring(number),-1))elseif number==0 then
hasil=1 else hasil=number end return hasil end function cemefunc(number)if number==0 or number==19 or number==28 then hasil=0 elseif number==1 or number==10 or number==29 then hasil=1 elseif number==2
or number==11 or number==20 then hasil=2 elseif number==3 or number==12 or number==21 or number==30 then hasil=3 else num1=math.floor(number/10)num2=number%10 hasil=string.sub(tostring(num1+num2),-1)
end return hasil end local ID_DL=1796 local ID_BGL=7188 local ID_BBGL=11550 local INV_TIMEOUT=6 local function nowSec()if os and os.time then return os.time()end return 0 end local function
isInvPending()return inv_pending>0 and(nowSec()-inv_pending)<=INV_TIMEOUT end local function parseInvDialog(d)local byId={dl=0,bgl=0,bbgl=0}local byTxt={dl=0,bgl=0,bbgl=0}local seenId={dl=false,bgl=
false,bbgl=false}for line in d:gmatch(_x("BgNQVwB2"))do local f={}for part in(line.._x("IQ")):gmatch(_x("dXNwdCE"))do f[#f+1]=part end local plain=Filter(line)local kind,hasId=nil,false for _,
idx in ipairs({5,4})do local n=tonumber(f[idx])if n==ID_DL then kind,hasId=_x("OTE"),true;break end if n==ID_BGL then kind,hasId=_x("Pzox"),true;break end if n==ID_BBGL then kind,hasId=_x("Pz86MQ"),true;break end end if not kind then local lower=plain:lower()if lower:find(_x("Pi84PCk0KzgtLn05NDwwMjM5fTEyPjY"),1,true)then kind=_x("OTE")elseif lower:find(_x("Pi84PCk0KzgtLn0/MTw+Nn06ODB9MTI+Ng"),1,true)then kind=_x("Pz86MQ")elseif lower:find(_x("Pi84PCk0KzgtLn0/MSg4fTo4MH0xMj42"),1,true)then kind=_x("Pzox")end end if
kind then local text=(hasId and Filter(f[3]or _x(""))or plain):lower()text=text:gsub(_x("Pi84PCk0KzgtLngudj8xPD42eC52OjgweC52MTI+Ng"),_x("")):gsub(_x("Pi84PCk0KzgtLngudj8xKDh4LnY6ODB4LnYxMj42"),_x("")):gsub(_x("Pi84PCk0KzgtLngudjk0PDAyMzl4LnYxMj42"),_x("")):gsub(_x("PzE8PjZ4LnY6ODB4LnYxMj42"),_x("")
):gsub(_x("PzEoOHgudjo4MHgudjEyPjY"),_x("")):gsub(_x("OTQ8MDIzOXgudjEyPjY"),_x(""))local amt if hasId then amt=tonumber(f[6])end if not amt then amt=tonumber(text:match(_x("BiUFAHgud3V4OXZ0"))or text:match(_x("eHV1eDl2dHh0"))or text:match(_x("dXg5dnR4LncGJQUA"))or text:match(_x("dXg5dnQ")))end amt=amt or 1 if hasId then byId[kind]=byId[kind]+amt
seenId[kind]=true else byTxt[kind]=byTxt[kind]+amt end if inv_debug then LogToConsole(_x("PWsGCxQYChQTCwA9PX0")..kind.._x("fSU")..amt..(hasId and _x("fXU/JH0UGXQ")or _x("fXU/JH0zPDA8dA")).._x("fWFwfQ")..plain)end end end local dl=seenId.dl and byId.dl or byTxt.dl local bgl=seenId.bgl and byId.bgl or byTxt.bgl local bbgl=seenId.bbgl and byId.bbgl or byTxt.bbgl
return dl,bgl,bbgl end local last_inv_key=_x("")local last_inv_t=-10 function ShowInvResult(name,dl,bgl,bbgl,rawDialog)name=Filter(name or _x("LTE8JDgv"))if type(rawDialog)==_x("LikvNDM6")and#
rawDialog>0 then last_inv_raw=rawDialog end local now=nowSec()local key=name.._x("IQ")..tostring(dl).._x("IQ")..tostring(bgl).._x("IQ")..tostring(bbgl)if key==last_inv_key and(now-last_inv_t)<2 then
return end last_inv_key,last_inv_t=key,now local NUM_COLORS={_x("bw"),_x("aQ"),_x("aA"),_x("aw"),_x("ZQ"),_x("ZA"),_x("PA"),_x("Mg"),_x("LQ")}local function rc()return _x("PQ")..NUM_COLORS[math.random
(#NUM_COLORS)]end local cdl,cbgl,cbbgl=rc(),rc(),rc()local line=_x("PSoG")..name.._x("AH09Ph4ZEWd9")..cdl..dl.._x("fT0qIX09OB4fGhFnfQ")..cbgl..bgl.._x("fT0qIX09Px4fHxoRZ30")..
cbbgl..bbgl TextOverlay(_x("dTo4MC50fQ")..line.._x("fXU7NC84KjIvNi50"))local Dialog=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpX").._x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPSoUMys4MykyLyR9ETI+Nn0eNTg+NiExODspIQ")..ID_DL.._x("IVc").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5AjE8PzgxIS4wPDExIXU6ODAudH09Kg0xPCQ4L2d9PW8")..name.._x("ITE4OykhVw").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE9Ph4ZEWd9")..cdl..dl.._x("ITE4Oykh")..ID_DL.._x("IVc").._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE9OB4fGhFnfQ")..cbgl
..bgl.._x("ITE4Oykh")..ID_BGL.._x("IVc").._x("PDk5AjE8PzgxAio0KTUCND4yMyEuMDwxMSE9Px4fHxoRZ30")..cbbgl..bbgl.._x("ITE4Oykh")..ID_BBGL.._x("IVc").._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5Ai4tPD44LyEuMDwxMSFX")..(last_inv_raw and _x("PDk5Aj8oKSkyMyE7KDExNDMrIT1vGygxMX0UMys4MykyLyQhMzI7MTw6LiFtIW0hVw")or _x("")).._x("PDk5AiwoND42AjglNCkhVw").._x("ODM5Ajk0PDEyOiE0Mys+NTg+NiEeMTIuOCEhVw")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end CALC_LTR=true local function calcEval(expr)expr=expr:gsub(_x("eC52"),_x("")):gsub(_x("BiUFAA"),_x("dw")):gsub(_x("Zw"),_x("cg"))if expr==_x("")then return nil,_x("ODYuLS84LjR9NjIuMjM6")end if expr:find(_x("BgN4OXhzeHZ4cHh3cnh4eAN4dXh0AA"))then return nil,_x("NjwvPDYpOC99KTQ5PDZ9KzwxNDk")end local pos=1 local sum local function peek()return expr:sub(pos,pos)end local function
number()local s=expr:match(_x("A3g5d3hzYng5dw"),pos)local n=tonumber(s)if not n then error(_x("PDM6Njx9KTQ5PDZ9KzwxNDk"))end pos=pos+#s return n end local unary local function primary
()if peek()==_x("dQ")then pos=pos+1 local v=sum()if peek()~=_x("dA")then error(_x("NigvKDM6fSk0OTw2fTE4Mzo2PC0"))end pos=pos+1 return v end return number()end local function power()local
base=primary()if peek()==_x("Aw")then pos=pos+1 return base^unary()end return base end unary=function()local c=peek()if c==_x("cA")then pos=pos+1;return-unary()end if c==_x("dg")then pos=pos+1;return
unary()end return power()end local function term()local v=unary()if CALC_LTR then return v end while true do local c=peek()if c==_x("dw")then pos=pos+1;v=v*unary()elseif c==_x("cg")then pos=pos+1 local
d=unary()if d==0 then error(_x("KTQ5PDZ9PzQuPH05ND88OjR9bQ"))end v=v/d elseif c==_x("eA")then pos=pos+1 local d=unary()if d==0 then error(_x("KTQ5PDZ9PzQuPH0wMjkoMTJ9bQ"))end v
=v%d else break end end return v end sum=function()local v=term()while true do local c=peek()if c==_x("dg")then pos=pos+1;v=v+term()elseif c==_x("cA")then pos=pos+1;v=v-term()elseif CALC_LTR and c==_x("dw")then pos=pos+1;v=v*term()elseif CALC_LTR and c==_x("cg")then pos=pos+1 local d=term()if d==0 then error(_x("KTQ5PDZ9PzQuPH05ND88OjR9bQ"))end v=v/d elseif CALC_LTR and c==_x("eA")then
pos=pos+1 local d=term()if d==0 then error(_x("KTQ5PDZ9PzQuPH0wMjkoMTJ9bQ"))end v=v%d else break end end return v end local ok,res=pcall(function()local v=sum()if pos<=#expr then error(_x("LjQzKTw2Ln0uPDE8NX05NH16")..peek().._x("eg"))end return v end)if not ok then return nil,(tostring(res):gsub(_x("A3NwZ3g5dmd4Lnc"),_x("")))end return res end local function
calcFormat(v)if v~=v or v==math.huge or v==-math.huge then return tostring(v)end if v==math.floor(v)and math.abs(v)<1e15 then return string.format(_x("eHNtOw"),v)end local s=string.format(_x("eHNsbTs"),v):gsub(_x("bXZ5"),_x("")):gsub(_x("eHN5"),_x(""))return s end CALC_DIALOG=false function ShowCalcResult(expr,out,err)local Dialog=_x("LjgpAjk4OzwoMSkCPjIxMi8hPSpX")..
_x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPWQePDE+KDE8KTIvfQ84LigxKSExODspIWxtaGtlIVc").._x("PDk5Ai4tPD44LyEuMDwxMSFX")if err then Dialog=Dialog.._x("PDk5Aik4JSk/MiUhPSoYNi4tLzguNGd9PT8")..expr.._x("IVc").._x("PDk5Aik4JSk/MiUhPWkYLy8yL2d9")..tostring(err).._x("IVc")else Dialog=Dialog.._x("PDk5Aik4JSk/MiUhPSoYNi4tLzguNGd9PT8")..expr.._x("IVc").._x("PDk5Aik4JSk/MiUhPWQVPC40MX09aWB9PW8")..out.._x("IVc")end Dialog=Dialog.._x("PDk5Ai4tPD44LyEuMDwxMSFX").._x("PDk5Aik4JSkCNDMtKCkhPjwxPgI4JS0vIRU0KSgzOn0xPDo0Z30h")..expr.._x("IWltIVc").._x("PDk5AiwoND42AjglNCkhVw").._x("ODM5Ajk0PDEyOiE+PDE+LzguKDEpIT1pHjEyLjg9PSE9bxU0KSgzOn0RPDo0PT0hVw")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=Dialog})end function RunCalcCommand(
expr)expr=(expr or _x("")):gsub(_x("IQ"),_x("")):gsub(_x("A3gudg"),_x("")):gsub(_x("eC52eQ"),_x(""))local val,err=calcEval(expr)if val==nil then TextOverlay(_x("PWQePDE+KDE8KTIvZ309aQ")
..tostring(err))LogToConsole(_x("PWQePDE+KDE8KTIvfT1pGC8vMi9nfQ")..tostring(err))if CALC_DIALOG then ShowCalcResult(expr,nil,err)end else local shown=expr:gsub(_x("eC52"),_x(""))local
out=calcFormat(val)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPWQVPC40MT0/AH09Kg")..shown.._x("fT1pYH09bw")..out)TextOverlay(_x("PWQePDE+KDE8KTIvfT1pZ309PwY9b30")..shown.._x("fT0/AH09ZBU8LjQxPWl9YH09bw")..out)if CALC_DIALOG then ShowCalcResult(shown,out)end end end STSPAM_DELAY=7000 STSPAM_DEFAULT=_x("EBQTfWh9HxoR")stspam_id=0 stspam_last=_x("")local function stspamEmoji()local e=GetRandomEmoji()local tries=0 while e==stspam_last and tries<10 do e=GetRandomEmoji()tries=tries+1 end
stspam_last=e return e end function StopStSpam()stspam_id=0 end function StartStSpam(text)text=(text or _x("")):gsub(_x("IQ"),_x("")):gsub(_x("A3gudg"),_x("")):gsub(_x("eC52eQ"),_x(""))if text==_x("")then text=STSPAM_DEFAULT end local myid=(stspam_id%1000000)+1 stspam_id=myid TextOverlay(_x("PW8YMzw/MTg5fT1tHCgpMn0OLTwwfT0qZ309Pw")..text.._x("fT0qdSk0PC19")..(
STSPAM_DELAY/1000).._x("fTkpNnQ"))RunThread(function()while stspam_id==myid do SendPacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIQ")..text.._x("fQ")..stspamEmoji())Sleep(STSPAM_DELAY)end end)
end function HandleStSpam(arg)arg=(arg or _x("")):gsub(_x("A3gudg"),_x("")):gsub(_x("eC52eQ"),_x(""))local low=arg:lower()if low==_x("LikyLQ")or low==_x("Mjs7")then StopStSpam()TextOverlay(_x("PWkZNC48PzE4OX09bRwoKTJ9Di08MA"))elseif arg==_x("")then if stspam_id~=0 then StopStSpam()TextOverlay(_x("PWkZNC48PzE4OX09bRwoKTJ9Di08MA"))else StartStSpam(_x(""))end else
StartStSpam(arg)end end STSPAM_MIN_DELAY=1000 function HandleSpDelay(arg)arg=(arg or _x("")):gsub(_x("eC52"),_x("")):lower()if arg==_x("")then TextOverlay(_x("PWQZODE8JH0uLTwwfS44NjwvPDM6Z309bw")..STSPAM_DELAY.._x("fTAufT0qdQ")..(STSPAM_DELAY/1000).._x("fTkpNnQ"))return end local n,unit=arg:match(_x("A3V4OXZ4c2J4OXd0dTBiLmJ0eQ"))n=tonumber(n)if not n then TextOverlay(_x("PWkbMi8wPCl9LjwxPDVzfR4yMykyNWd9PW9yLi05ODE8JH1qbW1tfT0qPCk8KH09b3IuLTk4MTwkfWou"))return end local ms=(unit==_x("Lg"))and(n*1000)or n ms=math.floor(ms)if ms<
STSPAM_MIN_DELAY then TextOverlay(_x("PWkZODE8JH0wNDM0MDwxfT1v")..STSPAM_MIN_DELAY.._x("fTAu"))return end STSPAM_DELAY=ms TextOverlay(_x("PW8ZODE8JH0uLTwwfTk0PCkoL302OH09Pw")..ms.._x("fTAufT0qdQ")..(ms/1000).._x("fTkpNnQ"))end ALLCMD=_x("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")GemTool={tiles={},range=5,minTiles=2,maxTiles=6}CheckGemsTile=false function GemTool.say(t)TextOverlay(t)LogToConsole(_x("PW8GGhgQDgB9")..t)end function GemTool.sideName(i)if i==1 then return _x("FjQvNA")elseif i==2 then return _x("FjwzPDM")end return _x("CTQxOH0")..i end function GemTool.myTile()local me=GetLocal and GetLocal()if not me then return end local x=(me.pos and me.pos.x)
or me.posX or me.x local y=(me.pos and me.pos.y)or me.posY or me.y if x and y then return math.floor(x/32),math.floor(y/32)end end function GemTool.objects()if not GetWorld()then return nil end return
GetObjectList()or{}end function GemTool.scan(withChand)local list=GemTool.objects()if not list then return nil end local found,total,per={},0,{}for _,o in pairs(list)do local item=o.itemid or o.
item_id or o.id local x=(o.pos and o.pos.x)or o.posX or o.x local y=(o.pos and o.pos.y)or o.posY or o.y if(item==112 or(withChand and(item==340 or item==341)))and x and y then local tx,ty=math.floor(x
/32),math.floor(y/32)for i,t in ipairs(GemTool.tiles)do if t.x==tx and t.y==ty then local amt=o.amount or o.count or 0 local uid=o.oid or(o.itemid or o.item_id)and o.id if item==112 then per[i]=(per[i
]or 0)+amt total=total+amt end found[#found+1]={uid=uid,x=x,y=y,tx=tx,ty=ty,amt=amt,item=item}break end end end end return found,total,per end function GemTool.chatTotals(per)local kiri,kanan=per[1]or
0,per[2]or 0 SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhdTo4MC50fT1kFjQvNH0pMik8MX1nfT1v")..kiri.._x("fT1kOjgwLnF9PTgWPDM8M30pMik8MX1nfT1v")..kanan.._x("fT1kOjgwLg"))end function GemTool.check()local found,total,per=GemTool.scan()if not found then return GemTool.say(_x("PWkcDRR9Mj83OD4pfSoyLzE5fSk0OTw2fTk0KTgwKDY8Mw"))end for
i,t in ipairs(GemTool.tiles)do LogToConsole(_x("PWQ")..GemTool.sideName(i).._x("fXU")..t.x.._x("cQ")..t.y.._x("dGd9PW8")..(per[i]or 0).._x("fRo4MC4"))end GemTool.chatTotals(per)GemTool.say(_x("PWQJMik8MX06ODAufTk0fSk0MThnfT1v")..total)end function GemTool.verdict(a,b)if a>21 and b>21 then return _x("FhQPFH0XGB8OfXt9FhwTHBN9FxgfDn1gfQ4YDxQ")end if a>21 then
return _x("FhQPFH0XGB8OcX0WHBMcE30KFBM")end if b>21 then return _x("FhwTHBN9FxgfDnF9FhQPFH0KFBM")end if a==b then return _x("DhgPFA")end if a==21 then return _x("FhQPFH0cCAkSfQoUEw")end if b==21 then return _x("FhwTHBN9HAgJEn0KFBM")end if a>b then return _x("FhQPFH0KFBM")end return _x("FhwTHBN9ChQT")end function GemTool.goTo(x,y)
for try=1,3 do FindPath(x,y)Sleep(800)local mx,my=GemTool.myTile()if mx==x and my==y then return true end end return false end function GemTool.collect()if GemTool.busy then return GemTool.say(_x("PWlyPjo4MC59MDwuNDV9PzgvNzwxPDM"))end if#GemTool.tiles<2 then return GemTool.say(_x("PWkcKSgvfTkoMSh9KTQxOH0WNC80fTk8M30WPDM8M30tPDY8NH1yOjw5OQ"))end local
found,_,per=GemTool.scan(true)if not found then return GemTool.say(_x("PWkcDRR9Mj83OD4pfSoyLzE5fSk0OTw2fTk0KTgwKDY8Mw"))end local ox,oy=GemTool.myTile()if not ox then return
GemTool.say(_x("PWkNMi40LjR9LTE8JDgvfSk0OTw2fSk4Lz88Pjw"))end local kiri,kanan=per[1]or 0,per[2]or 0 GemTool.busy=true RunThread(function()local ok,err=pcall(function()local missed=
0 for _,t in ipairs(GemTool.tiles)do local here={}for _,g in ipairs(found)do if g.uid and g.tx==t.x and g.ty==t.y then here[#here+1]=g end end if#here>0 then if GemTool.goTo(t.x,t.y)then for _,g in
ipairs(here)do SendPacketRaw(false,{type=11,value=g.uid,x=g.x,y=g.y})Sleep(100)end Sleep(300)if(getItemCount(340)or 0)>0 then SendPacketRaw(false,{type=3,value=340,px=t.x,py=t.y,x=t.x*32,y=t.y*32})
Sleep(200)end else missed=missed+1 end end end if not GemTool.goTo(ox,oy)then GemTool.say(_x("PWkaPDo8MX02ODA/PDE0fTY4fS0yLjQuNH08Kjwx"))end if missed>0 then return GemTool.say(_x("PWk")..missed.._x("fSk0MTh9KTQ5PDZ9PzQuPH05NDk8KTwzOjRxfTU8LjQxfT84MSgwfTk0KDAoMDY8Mw"))end local text=_x("PWQWFA8UfT0qBj1v")..kiri.._x("PSoAfT1pcnJ9PSoGPW8")..kanan.._x("PSoAfT04FhwTHBN9PSpgY309bw")..GemTool.verdict(kiri,kanan)GemTool.say(text)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhdTo4MC50fQ")
..text)end)GemTool.busy=false if not ok then GemTool.say(_x("PWkYLy8yL2d9")..tostring(err))end end)end function GemTool.scanAt(tx,ty)local list=GemTool.objects()if not list then return nil end
local total,stacks=0,0 for _,o in pairs(list)do local item=o.itemid or o.item_id or o.id local x=(o.pos and o.pos.x)or o.posX or o.x local y=(o.pos and o.pos.y)or o.posY or o.y if item==112 and x and y
then local ox,oy=math.floor(x/32),math.floor(y/32)if ox==tx and oy==ty then local amt=o.amount or o.count or 0 total=total+amt stacks=stacks+1 end end end return total,stacks end BtaxTool={range=5,
taxPct=5,tiles={},maxTiles=2}BtaxTool.value={[242]=1,[1796]=100,[7188]=10000,[11550]=1000000}BtaxTool.name={[242]=_x("PWQKEQ"),[1796]=_x("PT4ZEQ"),[7188]=_x("PTgfGhE"),[11550]=_x("PT8fHxoR")}function BtaxTool.fmt(wl)if wl<=0 then return _x("PSpt")end local out={}for _,id in ipairs({11550,7188,1796,242})do local v=BtaxTool.value[id]local n=math.floor(wl/v)if n>0 then out[#out+1]=_x("PW8")..n.._x("fQ")..BtaxTool.name[id]wl=wl-n*v end end return table.concat(out,_x("fQ")).._x("PSo")end function BtaxTool.dl(wl)local d=wl/100 if d==math.floor(d)then return tostring(math.floor(d))
end return string.format(_x("eHNvOw"),d)end function BtaxTool.collect()
  if BtaxTool.busy then return GemTool.say(_x("PWlyPyk8JX0wPC40NX0/OC83PDE8Mw")) end
  if #BtaxTool.tiles < 2 then return GemTool.say(_x("PWkcKSgvfW99KTQxOH0ZNC4tMTwkfR8yJX05KDEofS08Njw0fXI/PDk5fXU2NC80fTE8MSh9NjwzPDN0")) end
  local function scan(t)
    local picks, sum = {}, 0
    for _, o in pairs(GemTool.objects() or {}) do
      local val = BtaxTool.value[o.id]
      local x, y = o.pos and o.pos.x, o.pos and o.pos.y
      local amt = o.amount or 0
      if val and x and y and o.oid and amt > 0 and math.floor(x/32) == t.x and math.floor(y/32) == t.y then
        picks[#picks+1] = {uid=o.oid, x=x, y=y}
        sum = sum + amt * val
      end
    end
    return picks, sum
  end
  local ox, oy = GemTool.myTile()
  if not ox then return GemTool.say(_x("PWkNMi40LjR9LTE8JDgvfSk0OTw2fSk4Lz88Pjw")) end
  local _, a = scan(BtaxTool.tiles[1])
  local _, b = scan(BtaxTool.tiles[2])
  if a == 0 or b == 0 then return GemTool.say(_x("PWkRMj42fT84MSgwfTw5PH05NH02ODkoPH0pNDE4fXUWNC80chY8MzwzdA")) end
  BtaxTool.busy = true
  RunThread(function()
    local ok, err = pcall(function()
      local sides, failed = {a, b}, false
      for i = 1, 2 do
        local t = BtaxTool.tiles[i]
        if GemTool.goTo(t.x, t.y) then
          for _, p in ipairs((scan(t))) do
            SendPacketRaw(false, {type=11, value=p.uid, x=p.x, y=p.y})
            Sleep(150)
          end
          Sleep(300)
          if #(scan(t)) > 0 then failed = true end
        else
          failed = true
        end
      end
      if not GemTool.goTo(ox, oy) then GemTool.say(_x("PWkaPDo8MX02ODA/PDE0fTY4fS0yLjQuNH08Kjwx")) end
      if failed then return GemTool.say(_x("PWkcOTx9KTQxOH0kPDM6fSk0OTw2fT80Ljx9OTQ5PCk8Mzo0cX0+ODZ9MTI+Nn0uOD48Lzx9MDwzKDwx")) end
      local kiri, kanan = sides[1], sides[2]
      local total = kiri + kanan
      local tax = math.floor(total * BtaxTool.taxPct / 100)
      BtaxTool.prize = total - tax
      BtaxTool.games = (BtaxTool.games or 0) + 1
      BtaxTool.sumTotal = (BtaxTool.sumTotal or 0) + total
      BtaxTool.sumTax = (BtaxTool.sumTax or 0) + tax
      BtaxTool.last = {kiri=kiri, kanan=kanan, total=total, tax=tax}
      BtaxTool.history = BtaxTool.history or {}
      table.insert(BtaxTool.history, {kiri=kiri, kanan=kanan, total=total})
      LogToConsole(_x("PWQGHwkcBQB9FjQvNGd9")..BtaxTool.fmt(kiri).._x("fT1kIX0WPDM8M2d9")..BtaxTool.fmt(kanan))
      if kiri ~= kanan then GemTool.say(_x("PWkGHwkcBQB9CTwvKDU8M30WNC80fTk8M30WPDM8M30pNDk8Nn0uPDA8fA")) end
      TextOverlay(_x("PWQJMik8MX0")..BtaxTool.fmt(total).._x("fT0qIX09aQ08Nzw2fQ")..BtaxTool.fmt(tax))
      SendPacket(2, _x("PD4pNDIzITQzLSgpVyEpOCUpIXUwODo8LTUyMzh0fT1kCRIJHBF9GhwQGGd9")..BtaxTool.fmt(total).._x("fT0qIX09aQ0cFxwWfQ")..BtaxTool.taxPct.._x("eGd9")..BtaxTool.fmt(tax))
      Sleep(1000)
      SendPacket(2, _x("PD4pNDIzITQzLSgpVyEpOCUpIXUtPC8pJHR9PW8VHBkUHBV9DRgQGBMcExpnfQ")..BtaxTool.fmt(total - tax).._x("fT1vdS08LykkdA"))
    end)
    BtaxTool.busy = false
    if not ok then GemTool.say(_x("PWkYLy8yL2d9")..tostring(err)) end
  end)
end
function GemTool.command(str)local cmd,args=str:match(_x("ISk4JSkhcnV4PHZ0dQYDVyEAd3Q"))if not cmd then return false end cmd=cmd:lower()if cmd==_x("Ojw5OQ")then
local x,y=args:match(_x("dXg5dnR4LnZ1eDl2dA"))x,y=tonumber(x),tonumber(y)if not x then x,y=GemTool.myTile()end if not x then GemTool.say(_x("PWkNMi40LjR9KTQ5PDZ9KTgvPzw+PA"))
return true end for _,t in ipairs(GemTool.tiles)do if t.x==x and t.y==y then GemTool.say(_x("PWkJNDE4fS4oOTw1fSk4Lzk8Oyk8Lw"))return true end end if#GemTool.tiles>=GemTool.maxTiles then
GemTool.say(_x("PWkQPDYuNDA8MX0")..GemTool.maxTiles.._x("fSk0MTg"))return true end table.insert(GemTool.tiles,{x=x,y=y})GemTool.say(_x("PW8")..GemTool.sideName(#GemTool.tiles).._x("fXUpNDE4fQ")..#GemTool.tiles.._x("dH05NCk8MD88NWd9PWQ")..x.._x("cQ")..y)elseif cmd==_x("Ojk4MQ")then local n=tonumber(args:match(_x("eDl2")))if n then if table.remove(GemTool.tiles,n
)then GemTool.say(_x("PWQJNDE4fQ")..n.._x("fTk0NTwtKC4"))else GemTool.say(_x("PWkTMjAyL30pNDE4fSk0OTw2fTw5PA"))end else GemTool.tiles={}GemTool.say(_x("PWQOODAoPH0pNDE4fTo4MC59OTQ1PC0oLg"))end elseif cmd==_x("Oj4xODwv")or cmd==_x("Ojk4MTwxMQ")then local n=#GemTool.tiles GemTool.tiles={}GemTool.say(_x("PWQOODAoPH0pNDE4fTk0NTwtKC59dT1v")..n.._x("PWR9KTQxOHRzfRwpKC99KDE8Mzp9LTw2PDR9PW9yOjw5OQ"))elseif cmd==_x("Pzw5OQ")then local x,y=args:match(_x("dXg5dnR4LnZ1eDl2dA"))x,y=tonumber(x),tonumber(y)if not x then x,y=GemTool.myTile()end if not x then GemTool.say(_x("PWkNMi40LjR9KTQ5PDZ9KTgvPzw+PA"))return true end for _,t in
ipairs(BtaxTool.tiles)do if t.x==x and t.y==y then GemTool.say(_x("PWkJNDE4fS04MDw0M30uKDk8NX0pOC85PDspPC8"))return true end end if#BtaxTool.tiles>=BtaxTool.maxTiles then GemTool.
say(_x("PWkQPDYuNDA8MX0")..BtaxTool.maxTiles.._x("fSk0MTh9LTgwPDQzc30VPC0oLn05KDEofS08Njw0fT1vcj85ODE"))return true end table.insert(BtaxTool.tiles,{x=x,y=y})GemTool.
say(_x("PW8JNDE4fS04MDw0M30")..GemTool.sideName(#BtaxTool.tiles).._x("fXUpNDE4fQ")..#BtaxTool.tiles.._x("dH05NCk8MD88NWd9PWQ")..x.._x("cQ")..y)elseif cmd==_x("Pzk4MQ")then local
n=tonumber(args:match(_x("eDl2")))if n then if table.remove(BtaxTool.tiles,n)then GemTool.say(_x("PWQJNDE4fS04MDw0M30")..n.._x("fTk0NTwtKC4"))else GemTool.say(_x("PWkTMjAyL30pNDE4fS04MDw0M30pNDk8Nn08OTw"))end else BtaxTool.tiles={}GemTool.say(_x("PWQOODAoPH0pNDE4fS04MDw0M305NDU8LSgu"))end elseif cmd==_x("Pyk8JQ")then
BtaxTool.collect()elseif cmd==_x("OjE0Lik")then for i,t in ipairs(GemTool.tiles)do LogToConsole(_x("PWQ")..GemTool.sideName(i).._x("Z30")..t.x.._x("cQ")..t.y)end GemTool.say(_x("PWQXKDAxPDV9KTQxOGd9PW8")..#GemTool.tiles)elseif cmd==_x("OjgwLg")or cmd==_x("Pjo4MC4")then if cmd==_x("OjgwLg")and#GemTool.tiles<GemTool.minTiles then if#GemTool.tiles==0 then
GemTool.say(_x("PWkcKSgvfSk0MTh9bH11NjQvNHR9OSgxKHx9PWQfOC85NC80fTk0fSk0MTh9NjQvNH0xPDEofTY4KTQ2fT1vcjo8OTk"))else GemTool.say(_x("PWkcKSgvfSk0MTh9b311NjwzPDN0fTkoMSh8fT1kHzgvOTQvNH05NH0pNDE4fTY8MzwzfTE8MSh9NjgpNDZ9PW9yOjw5OQ"))end elseif#GemTool.tiles==0 then GemTool.say(_x("PWkcKSgvfSk0MTh9OSgxKH0tPDY8NH1yOjw5OQ"))elseif cmd==_x("OjgwLg")then GemTool.check()else GemTool.collect()end elseif cmd==_x("PjU4PjY6ODAu")then CheckGemsTile=not
CheckGemsTile if CheckGemsTile then GemTool.say(_x("PW8eNTg+Nho4MC59HBYJFBt9PWRwfS0oNigxfSk0MTh9KDMpKDZ9MTQ1PCl9NygwMTw1fTo4MC59OTR9KTQxOH00KSg"))else
GemTool.say(_x("PWkeNTg+Nho4MC59ExITHBYJFBs"))end else return false end return true end function GemTool.dropAll(total)if not total or total<=0 then return GemTool.say(_x("PWkeMjMpMjVnfXIZH31sZG9obQ"))end if GemTool.dbBusy then return GemTool.say(_x("PWkZH30wPC40NX0/OC83PDE8M3F9KSgzOjoofS44PzgzKTwv"))end local locks={{id=11550,v=
1000000,n=_x("Hx8aEQ")},{id=7188,v=10000,n=_x("HxoR")},{id=1796,v=100,n=_x("GRE")},{id=242,v=1,n=_x("ChE")}}local rest,plan,info=total,{},_x("")for _,l in ipairs(locks)do local use=math.min(math
.floor(rest/l.v),getItemCount(l.id)or 0)if use>0 then plan[#plan+1]={id=l.id,c=use,n=l.n}rest=rest-use*l.v info=info.._x("fQ")..use.._x("fQ")..l.n end end if rest>0 then return GemTool.say(_x("PWkGGR8AfR88KTwxcX0xMj42fTk0fR8NfSk0OTw2fT4oNigtci04Pjw1PDN9NigvPDM6c30ONC48fQ")..rest.._x("fQoR"))end GemTool.dbBusy=true RunThread(function()for _,p in ipairs
(plan)do if(getItemCount(p.id)or 0)<p.c then GemTool.dbBusy=false return GemTool.say(_x("PWkGGR8AfR84LzU4Myk0cX0")..p.n.._x("fSk0OTw2fT4oNigt"))end SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghOS8yLVc0KTgwAjkvMi0h")..p.id.._x("IVc0KTgwAj4yKDMpIQ")..p.c)table.insert(derop_dialog,_x("PWkZLzItLTg5fT1+")..p.c.._x("fT1k")..p.n)Sleep(700)end GemTool.dbBusy=false local msg=_x("dTA4OjwtNTIzOHR9PWQZDxINZw") for _,p in ipairs(plan)do msg=msg.._x("fXU")..p.n:lower().._x("dH09bw")..p.c.._x("fT0q")..p.n end SendPacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIQ")..msg)end) return true end
function ProxyRekap(note)
    local d = {_x("LjgpAjk4OzwoMSkCPjIxMi8hPTI"), _x("PDk5AjE8PzgxAio0KTUCND4yMyE/NDohPSoPODY8LX0NOC8wPDQzPDMhMTg7KSFsamRrIQ"), _x("PDk5Ai4tPD44LyEuMDwxMSE")}
    local function add(t) d[#d+1] = _x("PDk5Ai4wPDExKTglKSE")..t.._x("ITE4Oykh") end
    add(_x("PWQXKDAxPDV9LTgvMDw0MzwzZ309bw")..(BtaxTool.games or 0))
    add(_x("PWQJMik8MX0/OC8wPDQzZ30")..BtaxTool.fmt(BtaxTool.sumTotal or 0))
    add(_x("PWkJMik8MX0tPDc8Nmd9")..BtaxTool.fmt(BtaxTool.sumTax or 0))
    add(_x("PWQNPDc8Nn0uODY8LzwzOmd9PWk")..BtaxTool.taxPct.._x("eA"))
    local l = BtaxTool.last
    if l then
      add(_x("PWQaPDA4fSk4Lzw2NTQvZ30WNC80fQ")..BtaxTool.fmt(l.kiri).._x("fT1kFjwzPDN9")..BtaxTool.fmt(l.kanan))
      add(_x("PWQJMik8MX0")..BtaxTool.fmt(l.total).._x("fT1pDTw3PDZ9")..BtaxTool.fmt(l.tax))
    end
    if BtaxTool.prize then add(_x("PW8VPDk0PDV9PzgxKDB9OTRwOS8yLWd9")..BtaxTool.fmt(BtaxTool.prize)) end
    for n, r in ipairs(BtaxTool.history or {}) do
      add('`9Game '..n..': Kiri '..BtaxTool.fmt(r.kiri)..' `9| Kanan '..BtaxTool.fmt(r.kanan)..' `9| Total '..BtaxTool.fmt(r.total))
    end
    for i, t in ipairs(BtaxTool.tiles) do add(_x("PWQJNDE4fTEyPjZ9")..GemTool.sideName(i).._x("Z309bw")..t.x.._x("cQ")..t.y) end
    for i, t in ipairs(GemTool.tiles) do add(_x("PWQJNDE4fTo4MC59")..GemTool.sideName(i).._x("Z309bw")..t.x.._x("cQ")..t.y) end
    if note then add(note) end
    d[#d+1] = _x("PDk5Ai4tPD44LyEuMDwxMSE")
    d[#d+1] = _x("PDk5Aik4JSkCNDMtKCkhLTw3PDYhDTw3PDZ9dXh0ZyE")..BtaxTool.taxPct.._x("IWgh")
    d[#d+1] = _x("PDk5Aj8oKSkyMyE/KTMCLzguOCkhPWkPOC44KX0NOC8wPDQzPDMhMzI7MTw6LiFtIW0h")
    d[#d+1] = _x("ODM5Ajk0PDEyOiEvODY8LQI/NyEJKCkoLSEONDAtPDN9DTw3PDYh")
    SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"), [1]=table.concat(d, _x("Vw"))})
end

function ProxyReset()
  if BtaxTool.busy then return ProxyRekap(_x("PWkJKDM6Oih9cj8pPCV9LjgxOC48NA")) end
  BtaxTool.games, BtaxTool.sumTotal, BtaxTool.sumTax, BtaxTool.last, BtaxTool.prize = 0, 0, 0, nil, nil
  BtaxTool.history = nil
  ProxyRekap(_x("PW8ZPCk8fS04LzA8NDM8M30uKDk8NX05NDwpKC99KDE8Mzo"))
end

function ProxyPajak(arg)
  local n = tonumber(arg)
  if arg == _x("") then return ProxyRekap() end
  if not n or n < 0 or n > 100 then return ProxyRekap(_x("PWkNPDc8Nn01PC8oLn08Mzo2PH1tfS48MC08NH1sbW0")) end
  BtaxTool.taxPct = n
  ProxyRekap(_x("PW8NPDc8Nn05NCg/PDV9MDgzNzw5NH0")..n.._x("eA"))
end

function ProxyDialog(str)
  if not str:find(_x("OTQ8MTI6AjM8MDghLzg2PC0CPzc"), 1, true) then return false end
  if str:find(_x("PygpKTIzHjE0PjY4OSE/KTMCLzguOCk"), 1, true) then
    ProxyReset()
  else
    local v = str:match(_x("Vy08Nzw2IXUGeDl4cwB2dA"))
    if v and tonumber(v) ~= BtaxTool.taxPct then ProxyPajak(v) end
  end
  return true
end

function ProxyExtra(cmd, arg)
  if cmd == _x("Lzg2PC0") then
    ProxyRekap()
  elseif cmd == _x("LTw3PDY") then
    ProxyPajak(arg)
  elseif cmd == _x("LzguOCk") then
    ProxyReset()
  elseif cmd == _x("Pjg2Og") then
    if #GemTool.tiles == 0 then GemTool.say(_x("PWkcKSgvfSk0MTh9OSgxKH0tPDY8NH1yOjw5OQ")) else GemTool.check() end
  elseif cmd == _x("OSk8JQ") then
    if not BtaxTool.prize or BtaxTool.prize <= 0 then
      GemTool.say(_x("PWkfODEoMH08OTx9NTw5NDw1c30XPDE8MzY8M31yPyk8JX05KDEo"))
    elseif GemTool.dropAll(BtaxTool.prize) then
      BtaxTool.prize = nil
    end
  elseif cmd == _x("OTwq") then
    local total = 0
    for id, val in pairs(BtaxTool.value) do total = total + (getItemCount(id) or 0) * val end
    if total <= 0 then GemTool.say(_x("PWkJNDk8Nn08OTx9MTI+Nn05NH00Mys4MykyLyQ")) else GemTool.dropAll(total) end
  else
    return false
  end
  return true
end
function onsendpacket(type,str) if ProxyDialog(str) then return true end local x, v = str:match(_x("ISk4JSkhcnV4PHZ0eC53dQZ4OXhzAHd0eC53eQ")) if x and ProxyExtra(x:lower(), v) then return true end local dbArg=str:
match(_x("ISk4JSkhcgYZOQAGHz8AeC52dXg5dnR4Lnd5"))if dbArg then GemTool.dropAll(tonumber(dbArg))return true end if str:find(_x("ISk4JSkhcj44Njp4Lnd5"))then if#GemTool.tiles<
2 then GemTool.say(_x("PWkcKSgvfTkoMSh9b30pNDE4Z31yOjw5OX05NH0pNDE4fRY0LzRxfTE8MSh9cjo8OTl9OTR9KTQxOH0WPDM8Mw"))return true end local found,_,per=GemTool.scan
()if not found then GemTool.say(_x("PWkSPzc4Pil9KjIvMTl9KTQ5PDZ9KTgvPzw+PA"))return true end local kiri,kanan=per[1]or 0,per[2]or 0 GemTool.say(_x("PWRhYX0WFA8UfT0qBj1v")..
kiri.._x("PSoAfT1pcnJ9PSoGPW8")..kanan.._x("PSoAfT04FhwTHBN9Y2M"))SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhdTo4MC50fT1kYWF9FhQPFH09KgY9bw")..kiri.._x("PSoAfT1pcnJ9PSoGPW8")..kanan.._x("PSoAfT04FhwTHBN9Y2N9dTo4MC50"))return true end if GemTool.command(str)then return true end if str:find(_x("ISk4JSkhcjwtNDE0Lil4Lnd5"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=BuildApiListDialog()})return true end if str:find(_x("ISk4JSkhcjwtNDE0Lil4LnY"))
then local kw=str:match(_x("ISk4JSkhcjwtNDE0Lil4LnZ1BgNXAHd0"))or _x("")SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=BuildApiListDialog(kw)})return true end if str:
find(_x("ISk4JSkhcj45OXgud3k"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=ALLCMD})return true end if str:find(_x("ISk4JSkhci4tOTgxPCR4Lnd5"))or str:find(_x("ISk4JSkhci4tOTgxPCR4LnY"))then HandleSpDelay(str:match(_x("ISk4JSkhci4tOTgxPCR4Lnd1BgNXAHd0"))or _x(""))return true end if str:find(_x("ISk4JSkhci4pLi08MHgud3k"))or str:find(_x("ISk4JSkhci4pLi08MHgudg"))then HandleStSpam(str:match(_x("ISk4JSkhci4pLi08MHgud3UGA1cAd3Q"))or _x(""))return true end if str:find(_x("ISk4JSkhcj48MT4oeC53eQ"))then ShowCalculator()return true end if str:find(_x("ISk4JSkhcj48MT4oeC52"))then RunCalcCommand(str:match(_x("ISk4JSkhcj48MT4oeC52dQYDVwB2dA"))or _x(""))return true end if str:find(_x("OTQ8MTI6AjM8MDghPjwxPi84LigxKQ"))then if str:find(_x("PygpKTIzHjE0PjY4OSE+PDE+Ajw6PDQz"))then RunCalcCommand(str:match(_x("PjwxPgI4JS0vIXUGA1cAd3Q"))or _x(""))end return true end if str:find(_x("OTQ8MTI6AjM8MDghNDMrPjU4PjY"),1,true)then if str:find(_x("PygpKTIzHjE0PjY4OSE7KDExNDMr"),1,true)then if last_inv_raw then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=last_inv_raw})else TextOverlay(_x("PWkZPCk8fTQzKzgzKTIvJH0/ODEoMH08OTxxfT44Nn00Myt9OSgxKHw"))end end return true end if str:find(_x("OTQ8MTI6AjM8MDghLTItKC0"))and str:find(_x("PygpKTIzHjE0PjY4OSErNDgqNDMr"))then inv_pending=nowSec()inv_name=_x("LTE8JDgv")local nid=tonumber(str:match(_x("MzgpFBkhdXg5dnQ")))if nid then for _,p in pairs(GetPlayerList()or{})do if p.netid==nid then inv_name=p.name break end end end end local tpbArg=str:match(_x("ISk4JSkhciktP3gud3UGeCoAd3R4Lnd5"))if tpbArg then if tpbArg==_x("")then tpback=not tpback if tpback then TextOverlay(_x("PTgYMzw/MTg5fT1uDSgzPjV9CQ19PSoxPDEofT04HzwxNDZ9PSp1PW4")..TPB_DELAY.._x("MC49KnQ"))else TextOverlay(_x("PWkZNC48PzE4OX09bg0oMz41fQkNfR88MTQ2"))end
elseif tonumber(tpbArg)then TPB_DELAY=math.max(0,math.min(5000,math.floor(tonumber(tpbArg))))tpback=true TextOverlay(_x("PTgJDR99OTgxPCRnfT1u")..TPB_DELAY.._x("MC59PSp1GDM8PzE4OXQ")
)else TextOverlay(_x("PW4JDR99OTgxPCR9Ljg2PC88MzpnfT04")..TPB_DELAY.._x("MC59PSohfS08Njw0fT1uciktP31saG0"))end return true end if str:find(_x("ISk4JSkhcik4Lik1MjI2eC53eQ"))then local ok=SendWebhook(_x("CTguKX0KOD81MjI2"),{{_x("Dik8KSgu"),_x("Cjg/NTIyNn0pOC81KD8oMzo")}})TextOverlay(ok and _x("PW8JOC4pfSo4PzUyMjZ9OTQ2NC80MA")or _x("PWkKOD81MjI2fT84MSgwfS40PC0"))return true end if str:find(_x("ISk4JSkhcjgwN3gud3k"))then emoji_Talk=not emoji_Talk if
emoji_Talk then TextOverlay(_x("PSoGPW0YMzw/MTh9PW8YMDI3NH0JPDE2fRAyOTg9KgA"))else TextOverlay(_x("PSoGPW0ZNC48PzE4fT1vGDAyNzR9CTwxNn0QMjk4PSoA"))end return
true end if emoji_Talk==true and str:find(_x("PD4pNDIzITQzLSgpVyEpOCUpIQ"))and not str:find(_x("ISk4JSkhcg"))and not str:find(_x("PX4GPT8dGS88Kj1+AA"),1,true)then local Text=
str:match(_x("ISk4JSkhdQYDVwB2dA"))SendPacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIT1+Bj0/HRkvPCo9fgB9")..GetRandomEmoji().._x("fWd9")..WarnaiKata(Text).._x("fQ"))return true
end if str:find(_x("PygpKTIzHjE0PjY4OSE+PDE+Ag"))and str:find(_x("OTQ8MTI6AjM8MDghPjwxPigxPCkyLw"))then local n1,n2=tonumber(str:match(_x("MygwAmwhdQZ4cABiBng5eHMAdnQ"))),tonumber(str:match(_x("MygwAm8hdQZ4cABiBng5eHMAdnQ")))if not n1 or not n2 then TextOverlay(_x("PWkQPC4oNjY8M305KDx9PDM6Njx9JDwzOn0rPDE0OXM"));return true end local btn=str:match(_x("PygpKTIzHjE0PjY4OSE+PDE+AnUGA1cAdnQ"))calc_Num_1=n1 calc_Num_2=n2 if btn==
_x("PDk5")then local Value=calc_Num_1+calc_Num_2;TextOverlay(_x("PT1kHjwxPigxPCkyL309fj1pZ309PwY9b30")..calc_Num_1 .._x("fT1pdn09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)LogToConsole(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pdn09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pdn09bw")..
calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)end if btn==_x("Lig/LikvPD4p")then local Value=calc_Num_1-calc_Num_2;TextOverlay(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcH09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)LogToConsole(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcH09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcH09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)end if btn
==_x("MCgxKTQtMSQ")then local Value=calc_Num_1*calc_Num_2;TextOverlay(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pd309bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)LogToConsole(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pd309bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pd309bw")..
calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)end if btn==_x("OTQrNDk4")then if calc_Num_2==0 then TextOverlay(_x("HjwxPigxPCkyL30LPDEoOGd9PWkePDN6KX05NCs0OTh9PyR9bXw"))LogToConsole(_x("HjwxPigxPCkyL30LPDEoOGd9PWkePDN6KX05NCs0OTh9PyR9bXw"))else local Value=
calc_Num_1/calc_Num_2;TextOverlay(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcn09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)
LogToConsole(_x("PWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcn09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPWQePDE+KDE8KTIvfT1+fT1pZ309PwY9b30")..calc_Num_1 .._x("fT1pcn09bw")..calc_Num_2 .._x("PT8AfT1kFTwuNDE9aX1gfT1v")..Value)end end
return true end if str:find(_x("PygpKTIzHjE0PjY4OSE4MDI3NAk8MTY4Lw"))then if emoji_Talk~=true then emoji_Talk=true TextOverlay(_x("PSoGPW0YMzw/MTh9PW8YMDI3NH0JPDE2fRAyOTg9KgA"))else emoji_Talk=false;TextOverlay(_x("PSoGPW0ZNC48PzE4fT1vGDAyNzR9CTwxNn0QMjk4PSoA"))end return true end if str
:find(_x("PD4pNDIzISovODM+NVchMzgpNDkhdXg5dnQ"))then id=str:match(_x("PD4pNDIzISovODM+NVchMzgpNDkhdXg5dnQ"))for _,player in pairs(GetPlayerList())do if player.netid==
tonumber(id)then playerName=player.name break end end if not pull and not kick and not ban then local targetId=tonumber(id)local targetName=_x("LTE8JDgv")for _,p in pairs(GetPlayerList()or{})do if
p.netid==targetId then targetName=p.name break end end RunThread(function()Sleep(300)inv_pending=nowSec()inv_name=targetName SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghLTItKC1XMzgpFBkh")..targetId.._x("IVc/KCkpMjMeMTQ+Njg5ISs0OCo0Mys"))end)end if pull==true then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghLTItKC1XMzgpFBkh")..id.._x("IVc/KCkpMjMeMTQ+Njg5IS0oMTE"))local target=GetPlayer(tonumber(id))SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPWQQNDN9aHBubX0/OjF9")..(target and target.name or _x("LTE8JDgv")))return true elseif kick==true or ban==true then TextOverlay(_x("PWkWND42ch88M30yKTIwPCk0Ln05NDMyMzw2KTQ7NjwzfTk8MTwwfT8oNDE5fTwwPDNz"))return true end end if str:find(_x("ciovLQ"))or str:find(_x("PygpKTIzHjE0PjY4OSEqLSgxMQ"))then if pull==false then pull=true kick=false ban=false TextOverlay(_x("PSoGPW0YMzw/MTh9Ci84Mz41fT1vDSgxMX09bRAyOTg9KgA"))return true
end elseif str:find(_x("cio2"))or str:find(_x("PygpKTIzHjE0PjY4OSEqNjQ+Ng"))then if kick==false then kick=true pull=false ban=false TextOverlay(_x("PSoGPW0YMzw/MTh9Ci84Mz41fT1pFjQ+Nn09bxAyOTg9KgA"))return true end elseif str:find(_x("cio/"))or str:find(_x("PygpKTIzHjE0PjY4OSEqPzwz"))then if ban==false then ban
=true kick=false pull=false TextOverlay(_x("PSoGPW0YMzw/MTh9Ci84Mz41fT1pHzwzfT1vEDI5OD0qAA"))return true end end if str:find(_x("ISk4JSkhcis5OD8oOngud3k"))then
inv_debug=not inv_debug TextOverlay(_x("PSoLNDgqfRQzK305OD8oOmd9PW8")..tostring(inv_debug))return true end if str:find(_x("cjww"))or str:find(_x("PygpKTIzHjE0PjY4OSE8MDgvbA"))then if buycemp==false then buycemp=true TextOverlay(_x("PW8YMzw/MTh9PWQfKCR9PT4eNTwwLQ"))return true else buycemp=false TextOverlay(_x("PWl9GTQuPD8xOH09ZB8oJH09Ph41PDAt"))return true end end if str:find(_x("cjw/"))or str:find(_x("PygpKTIzHjE0PjY4OSE8MDgvbw"))then if buycemp2==false then buycemp2=true
TextOverlay(_x("PW8YMzw/MTh9PWQfKCR9PT4eNTwwLQ"))return true else buycemp2=false TextOverlay(_x("PWl9GTQuPD8xOH09ZB8oJH09Ph41PDAt"))return true end end if str:find(_x("cj4r"))or str:find(_x("PygpKTIzHjE0PjY4OSE+KzkxNjg/OjE"))then if cbgl==false then cbgl=true TextOverlay(_x("PW8YMzw/MTg5fT1tGzwuKX0eNTwzOjh9Hh8aEQ"))return true else
cbgl=false TextOverlay(_x("PWkZNC48PzE4OX09bRs8Lil9HjU8Mzo4fR4fGhE"))return true end end if str:find(_x("Oy80ODM5Lg"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})end if str:find(_x("PygpKTIzHjE0PjY4OSE8MDgvMTg2"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=amerbos})end if str
:find(_x("PygpKTIzHjE0PjY4OSExNDM2Pzw+Ng"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})end if str:find(_x("PygpKTIzHjE0PjY4OSExMjM2Pzw+Ng"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=OLD_MORE})end if str:find(_x("PygpKTIzHjE0PjY4OSEoND4yMTIv"))and str:find(_x("OTQ8MTI6AjM8MDghMDw0MzA4Myg"))then ShowColorMenu()return true end if str:find(_x("OTQ8MTI6AjM8MDghKDQ+MjEyLw"))then local key=str:match(_x("PygpKTIzHjE0PjY4OSE+MjECdXgqdnQ"))if key==_x("Pzw+Ng")then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})return true elseif key and UI_THEMES[key]then UI_BG
,UI_BORDER=UI_THEMES[key][2],UI_THEMES[key][3]TextOverlay(_x("PSoIFH0eMjEyL2d9PTg")..UI_THEMES[key][1])SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})return true end
end if str:find(_x("PygpKTIzHjE0PjY4OSE0Mzsy"))and str:find(_x("OTQ8MTI6AjM8MDghMDw0MzA4Myg"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=cmd})return
true end if str:find(_x("PygpKTIzHjE0PjY4OSE+PDE+KDE8KTIv"))and str:find(_x("OTQ8MTI6AjM8MDghMDw0MzA4Myg"))then ShowCalculator()return true end if str:find(_x("PygpKTIzHjE0PjY4OSEuOCkpNDM6Lg"))and str:find(_x("OTQ8MTI6AjM8MDghMDw0MzA4Myg"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=OLD_MORE})return true end
if str:find(_x("PygpKTIzHjE0PjY4OSE8PzIoKQ"))and str:find(_x("OTQ8MTI6AjM8MDghMDw0MzA4Myg"))then TextOverlay(_x("PT8dGS88KhkyLzB9C299PSpwfR4oLikyMH0IFH0JODAtMTwpOA"))return true end if str:find(_x("PygpKTIzHjE0PjY4OSE+PDE+KA"))then ShowCalculator();return true end if str:find
(_x("PygpKTIzHjE0PjY4OSEtLzIlJD4wOQ"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=cmd})end if str:find(_x("ci0vMiUk"))or str:find(_x("chkvPCoZMi8w"))then
SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})end if str:find(_x("PygpKTIzHjE0PjY4OSEwMjkwODMo"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p")
,[1]=MAIN_MENU})end if str:find(_x("PygpKTIzHjE0PjY4OSEqLzgzPjUwODMo"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=WRENCH})end if str:find(_x("PygpKTIzHjE0PjY4OSE/Ljk/"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=OLD_MORE})end if str:find(_x("PygpKTIzHjE0PjY4OSEpOC04LjgpPDM"))then
SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MOVEINSTA})end if str:find(_x("PygpKTIzHjE0PjY4OSEvMigxOCkpOC4xMg"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=CEKROLET})end if str:find(_x("PygpKTIzHjE0PjY4OSEvODA4LDgwODE4MDg"))then SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=REME})end
if str:find(_x("ci84MDg"))or str:find(_x("PygpKTIzHjE0PjY4OSEwLzgwOA"))then reme=not reme qeme=false leme=false lewa=false ceme=false local status=reme and _x("GDM8PzE4OQ")or _x("GTQuPD8xODk")SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09bw")..status.._x("fT1tDzgwOH0QMjk4"))TextOverlay(_x("PW8")..status.._x("fT1tDzgwOH0QMjk4"))return true end if str:find(_x("ciw4MDg"))or str:find(_x("PygpKTIzHjE0PjY4OSEwLDgwOA"))then qeme=not qeme reme=false leme=false lewa=false ceme=false local
status=qeme and _x("GDM8PzE4OQ")or _x("GTQuPD8xODk")SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09bw")..status.._x("fT1tDDgwOH0QMjk4"))
TextOverlay(_x("PW8")..status.._x("fT1tDDgwOH0QMjk4"))return true end if str:find(_x("cjE4MDg"))or str:find(_x("PygpKTIzHjE0PjY4OSEwMTgwOA"))then leme=not leme reme=false qeme=
false ceme=false lewa=false local status=leme and _x("GDM8PzE4OQ")or _x("GTQuPD8xODk")SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09bw")..status.._x("fT1tETgwOH0QMjk4"))TextOverlay(_x("PW8")..status.._x("fT1tETgwOH0QMjk4"))return true end if str:find(_x("cjE4Kjw"))or str:find(_x("PygpKTIzHjE0PjY4OSEwMTgqPA"))then
lewa=not lewa reme=false qeme=false leme=false ceme=false local status=lewa and _x("GDM8PzE4OQ")or _x("GTQuPD8xODk")SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09bw")..status.._x("fT1tETgqPH0QMjk4"))TextOverlay(_x("PW8")..status.._x("fT1tETgqPH0QMjk4"))return true end if
str:find(_x("cj44MDg"))or str:find(_x("PygpKTIzHjE0PjY4OSEwPjgwOA"))then ceme=not ceme reme=false qeme=false leme=false lewa=false local status=ceme and _x("GDM8PzE4OQ")or _x("GTQuPD8xODk")SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09bw")..status.._x("fT1tHjgwOH0QMjk4"))TextOverlay(_x("PW8")..status.._x("fT1tHjgwOH0QMjk4"))return true end if str:find(_x("ciktOQ"))or str:find(_x("PygpKTIzHjE0PjY4OSE/MiUpLQ"))then if tpdisplay==false then tpdisplay=true TextOverlay(_x("PW8YMzw/MTg5fT1kFyguKX0NKDM+NX0ZNC4tMTwkfR8yJQ"))return true else tpdisplay=false TextOverlay(_x("PWkZNC48PzE4OX09ZAktfTk0Li0xPCR9PzIl"))return true end end if
str:find(_x("ISk4JSkhcj8uOT94Lnd5"))or str:find(_x("PygpKTIzHjE0PjY4OSE/Ljk/"))then if sdbb==false then sdbb=true TextOverlay(_x("PW8YMzw/MTg5fT1tHzEyNn0OGR8"))
return true else sdbb=false TextOverlay(_x("PWkZNC48PzE4OX09bR8xMjZ9Dhkf"))return true end end if str:find(_x("cj8xKDg"))then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghNDM7MgI/MiVXPygpKTIzHjE0PjY4OSEwPDY4Aj8xKDg6MQ"))TextOverlay(_x("PSoOKD4+OC4uOygxMSR9HjIzKzgvKX09bx8xPD42fT0qCTJ9PW8fMSg4"))return true elseif str:find(_x("cj8xPD42"))then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghNDM7MgI/MiVXPygpKTIzHjE0PjY4OSEwPDY4Aj86MQ"))return true end if str:find(_x("cioyOw"))or str:find(_x("PygpKTIzHjE0PjY4OSEqMjs7"))then ban=false kick=false pull=false TextOverlay(_x("PSoGPWkZFA4cHxEYGX09KgoPGBMeFX09bxASGRg9KgA"))return true end if str:find(_x("ci8x")
)then relog()return true end if str:find(_x("cip9dXg5dnQ"))then count=str:match(_x("cip9dXg5dnQ"))c=tonumber(count)if getItemCount(242)>=c then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghOS8yLVc0KTgwAjkvMi0hb2lvIVc0KTgwAj4yKDMpIQ")..count)local logMsg=_x("BgoyLzE5Z309bw")..(getWorldName and
getWorldName()or _x("CBMWExIKEw")).._x("PSoAfT1pGS8yLS04OX09fg")..count.._x("fT1kHgoR")table.insert(derop_dialog,logMsg)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09axkvMi0tODl9PX4")..count.._x("fT1kHgoR"))else TextOverlay(_x("PWkGGQ8SDQB9Gjw6PDFnfR4KEX0pNDk8Nn0+KDYoLXw"))end return true end if str:find(_x("cjl9dXg5dnQ"))then count=str:match(_x("cjl9dXg5dnQ"))c=tonumber(count)if getItemCount(
1796)>=c then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghOS8yLVc0KTgwAjkvMi0hbGpkayFXNCk4MAI+MigzKSE")..count)local logMsg=_x("BgoyLzE5Z309bw")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PSoAfT1pGS8yLS04OX09fg")..count.._x("fT04HhkR")table.insert(derop_dialog,logMsg)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09axkvMi0tODl9PX4")..count.._x("fT0+HhkR"))else TextOverlay(_x("PWkGGQ8SDQB9Gjw6PDFnfR4ZEX0pNDk8Nn0+KDYoLXw"))end return true end if str:find(_x("cj8xfXV4OXZ0"))then count=str:match(_x("cj8xfXV4OXZ0"))c=tonumber(count)if
getItemCount(7188)>=c then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghOS8yLVc0KTgwAjkvMi0hamxlZSFXNCk4MAI+MigzKSE")..count)local logMsg=_x("BgoyLzE5Z309bw")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PSoAfT1pGS8yLS04OX09fg")..count.._x("fT04Hh8aEQ")table.insert(derop_dialog,logMsg)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09axkvMi0tODl9PX4")..count.._x("fT04Hh8aEQ"))else TextOverlay(_x("PWkGGQ8SDQB9Gjw6PDFnfR4fGhF9KTQ5PDZ9Pig2KC18"))end return true end if str:find(_x("cj8/fXV4OXZ0"))then count=str:match(_x("cj8/fXV4OXZ0"))c=tonumber(count)if
getItemCount(11550)>=c then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghOS8yLVc0KTgwAjkvMi0hbGxoaG0hVzQpODACPjIoMykh")..count)local logMsg=
_x("BgoyLzE5Z309bw")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PSoAfT1pGS8yLS04OX09fg")..count.._x("fT0/Hh8fGhE")table.insert(derop_dialog,logMsg)SendPacket(2
,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09axkvMi0tODl9PX4")..count.._x("fT0/Hh8fGhE"))else TextOverlay(_x("PWkGGQ8SDQB9Gjw6PDFnfR4fHxoRfSk0OTw2fT4oNigtfA"))end return true end if str:find(_x("cj4/"))then wear(7188)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09aR8vODw2fT04Hh8aEX09bykyfT0+HhkR"))return true end if str:find(_x("cio5fXV4OXZ0"))then WdBgl=str:match(_x("cio5fXV4OXZ0"))SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghPzwzNgIqNCk1OS88Klc/OjECPjIoMykh")..WdBgl)TextOverlay(_x("PSoKNCk1OS88Kn09bw")..WdBgl.._x("fT04Hh8aEQ"))return true end if str:find(_x("cjk4LTJ9dXg5dnQ"))or str:find(_x("cjktfXV4OXZ0"))then DpBgl=str:match(_x("cjk4LTJ9dXg5dnQ"))or str:match(_x("cjktfXV4OXZ0"))SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghPzwzNgI5OC0yLjQpVz86MQI+MigzKSE")..
DpBgl)TextOverlay(_x("PSoZOC0yLjQpfT1v")..DpBgl.._x("fT04Hh8aEQ"))return true end if str:find(_x("PygpKTIzHjE0PjY4OSEuMj40PDEtMi8pPDE"))then SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghLjI+NDwxVz8oKSkyMx4xND42ODkhPzw+Ng"))TextOverlay(_x("PWoKODE+MjA4fSkyfRMyLzA8MX0OMj40PDF9DTIvKTwx"))return true end if str:find(_x("PygpKTIzHjE0PjY4OSE+NTg+Ng4tNDMRMjou"))then ShowPlayerSpins();return true end if
str:find(_x("PygpKTIzHjE0PjY4OSE7PDY4Ly0xPCQ4Lw"))then ShowPlayerFaker();return true end if str:find(_x("PygpKTIzHjE0PjY4OSEtMTwkOC8pPDY4"))then ShowCollect();return
true end if str:find(_x("PygpKTIzHjE0PjY4OSEtMTwkOC85LzIt"))then ShowDropping();return true end if str:find(_x("PygpKTIzHjE0PjY4OSEvOC44KRkRMjou"))and str:find(_x("OTQ8MTI6AjM8MDghLi00MxEyOi4"))then ResetDLogs();ShowDropping();return true end if str:find(_x("PygpKTIzHjE0PjY4OSEvOC44KR4RMjou"))and str:find(_x("OTQ8MTI6AjM8MDghLi00MxEyOi4"))then ResetCLogs();ShowCollect();return true end if str:find(_x("PygpKTIzHjE0PjY4OSEvOC44KQ4tNDMRMjou"))and str:find(_x("OTQ8MTI6AjM8MDghLi00MxEyOi4"))then ResetSpinLogs();ShowPlayerSpins();return true end return false end function onvariant(var)if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and
isInvPending()and type(var[1])==_x("LikvNDM6")then local d=var[1]local low=d:lower()local looksInv=(low:find(_x("NDMrODMpMi8k"))or d:find(_x("IQ")..ID_DL.._x("IQ"))or d:find(_x("IQ")..ID_BGL
.._x("IQ"))or d:find(_x("IQ")..ID_BBGL.._x("IQ"))or low:find(_x("OTQ8MDIzOX0xMj42"))or low:find(_x("OjgwfTEyPjY")))if looksInv and not d:find(_x("PDk5Aj8oKSkyMyErNDgqNDMr"))
and not d:find(_x("ODM5Ajk0PDEyOiEtMi0oLQ"))then if inv_debug then local nItems,lockLines,pageHint=0,{},false for ln in d:gmatch(_x("BgNQVwB2"))do if ln:find(_x("Azw5OQI/KCkpMjMCKjQpNQI0PjIz"))or ln:find(_x("Azw5OQIxPD84MQIqNCk1AjQ+MjM"))then nItems=nItems+1 end if ln:find(_x("IQ")..ID_DL.._x("IQ"),1,true)or ln:find(_x("IQ")..ID_BGL
.._x("IQ"),1,true)or ln:find(_x("IQ")..ID_BBGL.._x("IQ"),1,true)or ln:find(_x("GTQ8MDIzOX0RMj42"),1,true)or ln:find(_x("GjgwfREyPjY"),1,true)then lockLines[#lockLines+1]=ln end local lw=
ln:lower()if lw:find(_x("MzglKQ"),1,true)or lw:find(_x("LTw6OA"),1,true)or lw:find(_x("MDIvOA"),1,true)then pageHint=true end end LogToConsole(_x("PWsGCxQYChQTCwA9PX0pMik8MX0/PC80Ln00KTgwZ30")..nItems.._x("fSF9PDk8fSkyMD8yMX01PDE8MDwzYmd9")..tostring(pageHint).._x("fSF9PzwvNC59MTI+Nmd9")..#
lockLines)for _,ln in ipairs(lockLines)do LogToConsole(_x("PWsGCxQYChQTC30REh4WAD09fQ")..ln)end if inv_debug_raw then LogToConsole(_x("PWsGCxQYChQTC30PHAoAPT19")..d:gsub(_x("Vw"),_x("fSN9")))end end inv_pending=0 local dl,bgl,bbgl=parseInvDialog(d)ShowInvResult(inv_name,dl,bgl,bbgl,d)return true end end if _x("EjMeMjMuMjE4EDguLjw6OA")==var[0]and var[1]:find(
_x("ei59Di08MDA4L30OMTwrOHM"))then return true end if _x("EjMeMjMuMjE4EDguLjw6OA")==var[0]then if var[1]:find(_x("Hgln"))then if var[1]:find(_x("dXN2dH0uLSgzfSk1OH0qNTU4MX0zMzl9OjIpfXVzdnQ"))or var[1]:find(_x("dXN2dH0uLSgzfSk1OH0qNTg4MX08Mzh9OjIpfXVzdnQ"))or var[1]:find(_x("dXN2dH0uLSgzfSk1OH0qNTg4MX0zMzl9OjIpfXVzdnQ"))or var[1]:find(_x("dXN2dH0uLTMzfSk1OH0qNTg4MX08Mzl9OjIpfXVzdnQ"))then local _spin=_x("BgoyLzE5Z309bw")..(
getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PT0AfT1pBhscFhgAfT09")..tostring(var[1])table.insert(faker_dialog,_spin)ka=var[1]:match(_x("YXVzdnRj"))p=var[1]:match(_x("Y3VzdnQ"))num=var[1]:match(_x("PDM5fToyKX11c3Z0PT18"))SendVariantList({[0]=_x("EjMcOTkTMik0OzQ+PCk0MjM"),[1]=_x("NDMpOC87PD44cjwpMjA0PgI/KCkpMjNzLykpOCU"),[
2]=_x("PWUaLzIqFBk9P2c9PX0")..Filter(ka).._x("fT1kCSQtOC99PW8aEh8REhY9aXx8"),[3]=_x("PCg5NDJyNSg/AjItODNzKjwr"),})for _,player in pairs(GetPlayerList())do if player.
name==ka then fakenetid=player.netid return true end end end end end if _x("EjMeMjMuMjE4EDguLjw6OA")==var[0]and var[1]:find(_x("Li0oM30pNTh9KjU4ODE"))then LogToConsole(tostring(var[
1]).._x("PT8GPWQPGBwRPT8A"))local _spin=_x("BgoyLzE5Z309bw")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PT0AfT0/Bj1vDxgcET0/AH09PQ")..tostring(var[1])
table.insert(spins_dialog,_spin)return true end if(_x("EjMeMjMuMjE4EDguLjw6OA")==var[0]or _x("EjMJOCUpEis4LzE8JA")==var[0])and type(var[1])==_x("LikvNDM6")then HandleClaimGems(
var[1])end if _x("EjMeMjMuMjE4EDguLjw6OA")==var[0]and var[1]:find(_x("HjIxMTg+KTg5"))then local jumlah=tonumber(var[1]:match(_x("dXg5dnQ")))local lockType=_x("")local itemID=nil if
var[1]:find(_x("CjIvMTl9ETI+Ng"))then lockType=_x("PWQeChE")itemID=242 elseif var[1]:find(_x("GTQ8MDIzOX0RMj42"))then lockType=_x("PT4eGRE")itemID=1796 elseif var[1]:find(_x("HzEoOH0aODB9ETI+Ng"))then lockType=_x("PTgeHxoR")itemID=7188 elseif var[1]:find(_x("HzE8PjZ9GjgwfREyPjY"))then lockType=_x("PT8eHx8aEQ")itemID=11550 end local
jumlahDiInventory=itemID and getItemCount(itemID)or 0 if itemID and jumlah and jumlah>0 and jumlahDiInventory>=jumlah then local logMsg=_x("BgoyLzE5Z309bw")..(getWorldName and getWorldName()or _x("CBMWExIKEw")).._x("PSoAfT1kHjIxMTg+KTg5fT1+")..jumlah.._x("fT1k")..lockType table.insert(kolek_dialog,logMsg)SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkhPT8GPX4ZLzwqGTIvMD0/AH09ZB4yMTE4Pik4OX09bw")..jumlah.._x("fQ")..lockType)end end if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and var[1]:find
(_x("CjIqcX0pNTwpei59OzwuKX05ODE0KzgvJHM"))then return true end if _x("EjMOGR8vMjw5PjwuKQ")==var[0]then if sdbb==true then TextOverlay(_x("PT9ycn09ZQ4WFA19DhkffT0/cnI"))return true end end if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and var[1]:find(_x("EjM4fR41PDAtPDozOH0fMikpMTg"))then return true end if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and var[1]:find(_x("PSoJODE4LTUyMzg"))then if buycemp2==true then x=var[1]:match(_x("ODA/ODkCOTwpPCElIXV4OXZ0"))y=var[1]:match(_x("ODA/ODkCOTwpPCEkIXV4OXZ0"))SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghKTgxOC01MjM4VzMoMCFobmplaCFXJSE")..x.._x("IVckIQ")..y.._x("IVc/KCkpMjMeMTQ+Njg5ITo4KT41PDAtbw"))TextOverlay(_x("PWQOKD4+OC4ufT1sHwgEfT1kHjU8MC0"))return true end end if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and var[1]:
find(_x("PSoJODE4LTUyMzg"))then if buycemp==true then x=var[1]:match(_x("ODA/ODkCOTwpPCElIXV4OXZ0"))y=var[1]:match(_x("ODA/ODkCOTwpPCEkIXV4OXZ0"))SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghKTgxOC01MjM4VzMoMCFobmplaCFXJSE")..x.._x("IVckIQ")..y.._x("IVc/KCkpMjMeMTQ+Njg5ITo4KT41PDAt"))
TextOverlay(_x("PWQOKD4+OC4ufT1sHwgEfT1kHjU8MC0"))return true end end if _x("EjMZNDwxMjoPOCwoOC4p")==var[0]and var[1]:find(_x("PSoJODE4LTUyMzg"))then if cbgl==true then
x=var[1]:match(_x("ODA/ODkCOTwpPCElIXV4OXZ0"))y=var[1]:match(_x("ODA/ODkCOTwpPCEkIXV4OXZ0"))SendPacket(2,_x("PD4pNDIzITk0PDEyOgIvOCkoLzNXOTQ8MTI6AjM8MDghKTgxOC01MjM4VzMoMCFobmplaCFXJSE")..x.._x("IVckIQ")..y.._x("IVc/KCkpMjMeMTQ+Njg5IT86MT4yMys4Lyk"))
TextOverlay(_x("fT1kHjIzKzgvKX09bB4ZEX09ZCkyfT0qbH09OB4fGhE"))return true end end if(reme or qeme or leme or ceme or lewa)and _x("EjMJPDE2Hyg/PzE4")==var[0]and type(var[2]
)==_x("LikvNDM6")and var[2]:find(_x("Li0oM30pNTh9KjU4ODE"))then local num=string.gsub(string.gsub(var[2]:match(_x("PDM5fToyKX11c3Z0")),_x("fHgA"),_x("")),_x("PQ"),_x(""))local
onlynumber=string.sub(num,2)local clearspace=string.gsub(onlynumber,_x("fQ"),_x(""))local h=string.gsub(string.gsub(clearspace,_x("fGo"),_x("")),_x("AA"),_x(""))local Number=tonumber(var[2]:gsub(_x("dT1zdA"),_x("")):match(_x("PDM5fToyKX11eDl2dA")))local Text=_x("PSoGPW8PGBwRPSoAfQ")..tostring(var[2]).._x("fQ")..getGame(tonumber(h))SendVariantList({[0]=_x("EjMJPDE2Hyg/PzE4"),[1]=var[1],[2]=Text,[3]=var[3]})return true end if(not reme and not qeme and not leme and not ceme and not lewa)and _x("EjMJPDE2Hyg/PzE4")==var[0]and type(var[2])==
_x("LikvNDM6")and var[2]:find(_x("Li0oM30pNTh9KjU4ODE"))then SendVariantList({[0]=_x("EjMJPDE2Hyg/PzE4"),[1]=var[1],[2]=_x("PT8GPWQPGBwRPT8AfQ")..var[2],[3]=var[3]})return
true end return false end local function myTile(a)local x,y=a and a.x,a and a.y if not(x and y)then local me=GetLocal and GetLocal()or nil if me then if type(me.pos)==_x("KTw/MTg")then x,y=me.pos.x
,me.pos.y else x,y=me.posX or me.x,me.posY or me.y end end end if x and y then return math.floor(x/32),math.floor(y/32)end end function raw(a)if CheckGemsTile and a.type==3 and(a.value==18 or a.value
==32)and a.px and a.py then local tx,ty=a.px,a.py RunThread(function()local total,stacks=GemTool.scanAt(tx,ty)local msg if total==nil then msg=_x("PWkcDRR9Mj83OD4pfSoyLzE5fSk0OTw2fTk0KTgwKDY8Mw")elseif total==0 then msg=_x("PWQJNDE4fXU")..tx.._x("cQ")..ty.._x("dGd9PWkJNDk8Nn08OTx9OjgwLg")else msg=_x("PWQJNDE4fXU")..tx.._x("cQ")..ty.._x("dGd9PW8")..total.._x("fT1kOjgwLn11PW8")..stacks.._x("fT1kKSgwLSg2PDN0")end GemTool.say(msg)if total~=nil then SendPacket(2,_x("PD4pNDIzITQzLSgpVyk4JSkh")..msg)end end)return true end if tpback and a.type==3 and a.value==18 then if tpback_busy then return true end local ox,oy=myTile(a)local tx,ty=a.px,a.py local
isDisplay=false if tx and ty then for _,tile in pairs(GetTiles())do if(tile.fg==1422 or tile.fg==2488)and tile.x==tx and tile.y==ty then isDisplay=true break end end end if isDisplay and ox and oy and
tx and ty then tpback_busy=true RunThread(function()FindPath(tx,ty)Sleep(TPB_DELAY)FindPath(ox,oy)tpback_busy=false end)return true end end if tpdisplay==true then if a.type==3 and a.value==18 then for
_,tile in pairs(GetTiles())do if tile.fg==1422 or tile.fg==2488 then if tile.x==a.px then RunThread(function()FindTP(a.px,a.py)end)return true end end end end end return false end RemoveHook(
"proxybj_send")RemoveHook("proxybj_variant")RemoveHook("proxybj_raw")AddHook("OnSendPacket","proxybj_send",onsendpacket)AddHook("OnVariant","proxybj_variant",onvariant)AddHook("OnSendPacketRaw",
"proxybj_raw",raw)LogToConsole(_x("PW8GGhgQDgB9CzgvLjR9FjQvNHIWPDM8M308Nik0O311MDQzfW99KTQxOHF9MDwlfWt0"))onsendpacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIXI/Ljk/"))SendPacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIT1pBj1pFDM3OD4pfQ0vMiUkfT0qHyR9Z309PxkvPCoZMi8wfT1vDikyLzg9aQA"))Sleep(1200)SendPacket(2,_x("PD4pNDIzITQzLSgpVyEpOCUpIXI"))SendVariantList({[0]=_x("EjMZNDwxMjoPOCwoOC4p"),[1]=MAIN_MENU})
-- END

-- ===== TAMBAHAN: /wrp, /mdelay, reset setelah /dtax =====
do
  local wrp = false
  local rawLama = raw
  local packetLama = onsendpacket

  local function teleport(x, y)
    RunThread(function() FindPath(x, y) end)
  end

  -- ===== /mdelay =====
  local tidur = Sleep
  STSPAM_DELAY = STSPAM_DELAY or 7000

  -- {kunci, delay asli di skrip, minimal, keterangan}
  local daftar = {
    {"pindah", 800, 200, "Jalan ke tile (/gems, /btax)"},
    {"gems", 100, 50, "Antar ambil gems"},
    {"chand", 200, 50, "Pasang chand"},
    {"btax", 150, 50, "Antar ambil taruhan"},
    {"cek", 300, 100, "Tunggu cek hasil / inventory"},
    {"drop", 700, 0, "Antar drop (/dtax, /daw)"},
    {"chat", 1000, 500, "Antar chat hasil /btax"},
  }
  local nilai, batas = {}, {tpb = 0, spam = 1000}
  for _, d in ipairs(daftar) do nilai[d[2]] = d[2]; batas[d[1]] = d[3] end

  nilai[700] = 100 -- drop /db, /dtax, /daw dipercepat

  Sleep = function(ms)
    if ms == STSPAM_DELAY then return tidur(ms) end
    return tidur(nilai[ms] or ms)
  end

  local function ubah(kunci, v)
    v = tonumber(v)
    if not v or not batas[kunci] then return false end
    v = math.max(batas[kunci], math.min(60000, math.floor(v)))
    if kunci == "tpb" then TPB_DELAY = v
    elseif kunci == "spam" then STSPAM_DELAY = v
    else
      for _, d in ipairs(daftar) do
        if d[1] == kunci then nilai[d[2]] = v end
      end
    end
    return true
  end

  local function menuDelay()
    local t = {"add_label_with_icon|big|`wPengaturan Delay (ms)|left|32|"}
    local function isi(k, ket, v)
      t[#t+1] = "add_text_input|" .. k .. "|" .. ket .. "|" .. v .. "|5|"
    end
    for _, d in ipairs(daftar) do isi(d[1], d[4], nilai[d[2]]) end
    isi("tpb", "TP balik (/tpb)", TPB_DELAY)
    isi("spam", "Spam teks", STSPAM_DELAY)
    t[#t+1] = "end_dialog|mdelay|Batal|Simpan|"
    SendVariantList({[0] = "OnDialogRequest", [1] = table.concat(t, "\n") .. "\n"})
  end

  -- wrench ke tile kosong / background / blok
  local function rawBaru(a)
    if wrp and a.type == 3 and a.value == 32 and a.px and a.py then
      teleport(a.px, a.py)
      return true -- menu wrench tidak dibuka
    end

    -- /tpb dijalankan di sini supaya delay-nya tidak tertukar
    if tpback and a.type == 3 and a.value == 18 and not CheckGemsTile then
      for _, tile in pairs(GetTiles()) do
        if tile.x == a.px and tile.y == a.py and (tile.fg == 1422 or tile.fg == 2488) then
          if tpback_busy then return true end
          local ox, oy = myTile(a)
          if not ox then break end
          local tx, ty = a.px, a.py
          tpback_busy = true
          RunThread(function()
            FindPath(tx, ty)
            tidur(TPB_DELAY)
            FindPath(ox, oy)
            tpback_busy = false
          end)
          return true
        end
      end
    end
    return rawLama(a)
  end

  -- ===== /wkiri dan /wkanan: ke sisi pemenang, drop hadiah, umumkan =====
  local winBusy = false
  local posDrop = {} -- posisi drop kiri (1) / kanan (2), diisi /setkiri /setkanan
  -- hadapkan karakter sebelum drop (32 = kanan, 48 = kiri)
  local function hadap(kiri)
    local me = GetLocal()
    if not me or not me.pos then return end
    SendPacketRaw(false, {type = 0, state = kiri and 48 or 32, x = me.pos.x, y = me.pos.y})
    tidur(250)
  end
  -- arah luar display box, dihitung dari titik tengah tile /badd
  local function hadapLuar()
    local a, b = BtaxTool.tiles[1], BtaxTool.tiles[2]
    local x = GemTool.myTile()
    if not (a and b and x) then return end
    local tengah = (a.x + b.x) / 2
    if x ~= tengah then hadap(x < tengah) end
  end
  local posTax -- tempat drop pajak, diisi /stax
  local function menang(i)
    local sisi = i == 1 and "KIRI" or "KANAN"
    local hadiah = BtaxTool.prize
    if winBusy or GemTool.dbBusy then return GemTool.say("`4Tunggu, proses sebelumnya belum selesai") end
    if not hadiah or hadiah <= 0 then return GemTool.say("`4Belum ada hadiah. Jalankan /btax dulu") end
    local t = posDrop[i] or BtaxTool.tiles[i] -- tanpa /set, pakai tile /badd
    if not t then return GemTool.say("`4Atur dulu tile pemain pakai /badd (kiri lalu kanan)") end
    local pajak = BtaxTool.last and BtaxTool.last.tax or 0
    winBusy = true
    RunThread(function()
      local ok, err = pcall(function()
        if not GemTool.goTo(t.x, t.y) then
          return GemTool.say("`4Gagal ke sisi " .. sisi .. ", hadiah belum di-drop")
        end
        hadap(i == 1)
        if not GemTool.dropAll(hadiah) then return end
        BtaxTool.prize, BtaxTool.last = nil, nil
        while GemTool.dbBusy do tidur(250) end
        tidur(1000)
        SendPacket(2, "action|input\n|text|(party) `2" .. sisi .. " WIN! `9HADIAH: " .. BtaxTool.fmt(hadiah) .. " `2(party)")

        -- setelah hadiah, antar pajak ke posisi /stax
        if pajak <= 0 then return end
        if not posTax then
          return GemTool.say("`4Pajak belum di-drop, atur dulu posisinya pakai /stax")
        end
        tidur(1000)
        if not GemTool.goTo(posTax.x, posTax.y) then
          return GemTool.say("`4Gagal ke posisi /stax, pajak belum di-drop")
        end
        hadap(posTax.kiri)
        GemTool.dropAll(pajak)
      end)
      winBusy = false
      if not ok then GemTool.say("`4Error: " .. tostring(err)) end
    end)
  end
  -- /gas 1 atau /gas 2: ambil gems, ambil taruhan, drop hadiah, drop pajak
  local gasBusy = false
  local function gas(i)
    if gasBusy or winBusy or BtaxTool.busy or GemTool.busy or GemTool.dbBusy then
      return GemTool.say("`4Tunggu, proses sebelumnya belum selesai")
    end
    if #GemTool.tiles < 2 then
      return GemTool.say("`4Atur dulu tile gems pakai /gadd (kiri lalu kanan)")
    end
    gasBusy = true
    RunThread(function()
      local ok, err = pcall(function()
        GemTool.collect()
        while GemTool.busy do tidur(250) end
        tidur(1000)
        if not BtaxTool.prize or BtaxTool.prize <= 0 then
          BtaxTool.collect()
          while BtaxTool.busy do tidur(250) end
          if not BtaxTool.prize or BtaxTool.prize <= 0 then return end
          tidur(1000)
        end
        menang(i)
      end)
      gasBusy = false
      if not ok then GemTool.say("`4Error: " .. tostring(err)) end
    end)
  end
  ALLCMD = (ALLCMD:gsub("end_dialog|allcmd", "add_textbox|`3-> `e/setkiri `watau `e/setkanan `w[`3Simpan posisi drop pemenang`w]|\nadd_textbox|`3-> `e/gas 1 `watau `e/gas 2 `w[`3Ambil gems dan taruhan, drop hadiah dan pajak`w]|\nadd_textbox|`3-> `e/stax `w[`3Simpan posisi drop pajak`w]|\nadd_textbox|`3-> `e/dtax 1 `watau `e/dtax 2 `w[`3Drop hadiah di luar Badd 1 / 2`w]|\nadd_textbox|`3-> `e/wkiri `watau `e/wkanan `w[`3Drop hadiah ke sisi pemenang`w]|\nend_dialog|allcmd", 1))

  -- ===== /DB: pecah lock otomatis (BBGL > BGL > DL > WL) sebelum drop =====
  local dropLama = GemTool.dropAll
  local urutan = {{id = 11550, v = 1000000}, {id = 7188, v = 10000}, {id = 1796, v = 100}, {id = 242, v = 1}}

  -- hasil: sisa yang belum bisa dibayar, lock yang perlu dipecah, total isi BP
  local function cekPecahan(total)
    local sisa, punya, pecah = total, 0, nil
    for _, l in ipairs(urutan) do
      local ada = getItemCount(l.id) or 0
      local pakai = math.min(math.floor(sisa / l.v), ada)
      sisa = sisa - pakai * l.v
      punya = punya + ada * l.v
      if l.v > 1 and ada > pakai then pecah = l end -- ambil yang terkecil
    end
    return sisa, pecah, punya
  end

  GemTool.dropAll = function(total)
    if not total or total <= 0 or GemTool.dbBusy then return dropLama(total) end
    local sisa, pecah, punya = cekPecahan(total)
    if sisa <= 0 or punya < total or not pecah then return dropLama(total) end
    GemTool.dbBusy = true
    RunThread(function()
      local ok, err = pcall(function()
        for _ = 1, 6 do
          local s, l = cekPecahan(total)
          if s <= 0 or not l then break end
          local sebelum = getItemCount(l.id) or 0
          if l.id == 11550 then
            SendPacket(2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bluegl")
          else
            wear(l.id)
          end
          tidur(900)
          if (getItemCount(l.id) or 0) >= sebelum then break end
        end
      end)
      GemTool.dbBusy = false
      if not ok then return GemTool.say("`4Error: " .. tostring(err)) end
      if cekPecahan(total) > 0 then
        return GemTool.say("`4Gagal pecah lock. Drop manual: /DB " .. math.floor(total))
      end
      dropLama(total)
    end)
    return true
  end

  local function packetBaru(tipe, str)
    local cmd = str:match("|text|/(%a+)%s*$")
    cmd = cmd and cmd:lower()

    local ronde = str:match("|text|/[Gg][Aa][Ss]%s*([12])%s*$")
    if ronde then
      gas(tonumber(ronde))
      return true
    end
    if cmd == "stax" then
      local x, y = GemTool.myTile()
      if x then
        posTax = {x = x, y = y, kiri = GetLocal().isleft}
        GemTool.say("`2Posisi drop pajak: `9" .. x .. "," .. y)
      end
      return true
    end
    if cmd == "setkiri" or cmd == "setkanan" then
      local x, y = GemTool.myTile()
      if x then
        posDrop[cmd == "setkiri" and 1 or 2] = {x = x, y = y}
        GemTool.say("`2Posisi drop " .. (cmd == "setkiri" and "Kiri" or "Kanan") .. ": `9" .. x .. "," .. y)
      end
      return true
    end
    -- /dtax 1 atau /dtax 2: drop di luar tile /badd nomor itu
    local nomor = str:match("|text|/[Dd][Tt][Aa][Xx]%s+([12])%s*$")
    if nomor then
      menang(tonumber(nomor))
      return true
    end
    if cmd == "wkiri" or cmd == "wkanan" then
      menang(cmd == "wkiri" and 1 or 2)
      return true
    end

    if cmd == "wrp" then
      wrp = not wrp
      TextOverlay(wrp and "`2Wrench Teleport ON" or "`4Wrench Teleport OFF")
      return true
    end

    if cmd == "mdelay" then
      menuDelay()
      return true
    end
    if str:find("dialog_name|mdelay", 1, true) then
      for k, v in str:gmatch("\n(%a+)|(%d+)") do ubah(k, v) end
      TextOverlay("`2Delay disimpan")
      return true
    end

    -- wrench ke pemain lain
    local netid = wrp and str:find("action|wrench", 1, true)
      and tonumber(str:match("netid|(%d+)"))
    local me = netid and GetLocal()
    if netid and not (me and me.netid == netid) then
      for _, p in pairs(GetPlayerList() or {}) do
        if p.netid == netid then
          local x = (p.pos and p.pos.x) or p.posX
          local y = (p.pos and p.pos.y) or p.posY
          if x and y then
            teleport(math.floor(x / 32), math.floor(y / 32))
            return true
          end
        end
      end
    end

    -- setelah /dtax: data permainan terakhir di-reset, total tetap
    local adaHadiah = BtaxTool.prize ~= nil and BtaxTool.prize > 0
    if cmd == "dtax" and adaHadiah then hadapLuar() end
    local hasil = packetLama(tipe, str)
    if cmd == "dtax" and adaHadiah and BtaxTool.prize == nil then
      BtaxTool.last = nil
      wrp = true -- wrench teleport otomatis ON
    end
    return hasil
  end

  RemoveHook("proxybj_raw")
  AddHook("OnSendPacketRaw", "proxybj_raw", rawBaru)
  RemoveHook("proxybj_send")
  AddHook("OnSendPacket", "proxybj_send", packetBaru)
end
