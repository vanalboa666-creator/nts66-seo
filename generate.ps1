# ================================================
# SEO 頁面生成器
# 用法: .\generate.ps1
# ================================================

$SportsFile = "C:\Users\User\Desktop\cn\体育投注.txt"
$BaccaratFile = "C:\Users\User\Desktop\cn\百家乐.txt"
$KeywordFiles = @{
    "sports" = $SportsFile
    "baccarat" = $BaccaratFile
}

$OutputDir = "C:\Users\User\Desktop\CL-SEOAUTO\pages"
$SitemapPath = "C:\Users\User\Desktop\CL-SEOAUTO\sitemap.xml"
$BaseURL = "https://nts66.com"

# 建立輸出資料夾
if (!(Test-Path $OutputDir)) { New-Item -ItemType Directory -Path $OutputDir | Out-Null }

# ---- 體育投注文章模板 ----
function Get-SportsHTML($keyword) {
    return @"
<!DOCTYPE html>
<html lang="zh-Hans">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="robots" content="index, follow">
<title>${keyword} - 官网入口 | 高赔率在线体育投注平台</title>
<meta name="description" content="${keyword}，亚洲领先在线体育投注平台，覆盖足球、篮球、网球等500+赛事，超高赔率实时更新，秒速存提款，24小时中文客服，新会员注册即享首存100%优惠！">
<meta name="keywords" content="${keyword},体育投注,在线投注,足球投注,篮球投注,体育博彩,高赔率投注">
<link rel="canonical" href="${BaseURL}/pages/${keyword}/">
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "${keyword} - 官方入口与投注指南",
  "description": "${keyword}完整投注指南，涵盖注册、存款、赔率分析等实用信息",
  "inLanguage": "zh-Hans"
}
</script>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Microsoft YaHei',sans-serif;background:#0d0d0d;color:#e0e0e0;line-height:1.8;font-size:16px}
.wrap{max-width:900px;margin:0 auto;padding:40px 20px}
h1{font-size:2rem;color:#c9a84c;margin-bottom:20px;border-bottom:2px solid #c9a84c;padding-bottom:12px}
h2{font-size:1.3rem;color:#f0d080;margin:32px 0 14px}
h3{font-size:1.1rem;color:#c9a84c;margin:20px 0 10px}
p{color:#bbb;margin-bottom:16px}
.faq{background:#161616;border:1px solid #2a2a2a;border-radius:8px;padding:24px;margin:32px 0}
.faq-item{border-bottom:1px solid #2a2a2a;padding:16px 0}
.faq-item:last-child{border-bottom:none}
.faq-q{color:#f0d080;font-weight:bold;margin-bottom:8px}
.faq-a{color:#999;font-size:.95rem}
footer{text-align:center;color:#555;font-size:.8rem;margin-top:60px;padding-top:20px;border-top:1px solid #2a2a2a}
</style>
</head>
<body>
<div class="wrap">

<h1>${keyword}</h1>

<p>${keyword}是目前亚洲最受欢迎的在线娱乐方式之一。随着互联网技术的发展，越来越多的玩家选择通过正规平台参与体育赛事投注，享受专业、安全、便捷的投注体验。</p>

<h2>什么是${keyword}？</h2>
<p>${keyword}是指通过正规持牌平台，对足球、篮球、网球、电竞等各类体育赛事进行预测投注的娱乐活动。正规平台提供实时赔率、多种盘口选择，让玩家在享受赛事的同时增加参与感。</p>

<h2>${keyword}平台如何选择？</h2>
<p>选择${keyword}平台时，应重点关注以下几点：</p>
<p><strong>持牌合法经营：</strong>正规平台必须持有国际权威博彩监管机构颁发的合法牌照，确保资金安全与公正性。</p>
<p><strong>赔率竞争力：</strong>优质平台的赔率返还率通常在95%以上，赔率越高代表玩家获利空间越大。</p>
<p><strong>存提款便利性：</strong>支持多种主流支付方式，存款即时到账，提款处理时间不超过30分钟为佳。</p>
<p><strong>客服服务质量：</strong>提供24小时中文在线客服，能及时解决账户、存提款等各类问题。</p>

<h2>${keyword}常见投注玩法</h2>
<p>主流${keyword}平台通常提供以下投注市场：亚盘（让球盘）、欧盘（胜平负）、大小球、波胆、半场/全场、角球数量等多种玩法，满足不同投注偏好的玩家需求。</p>

<h2>新手如何开始${keyword}？</h2>
<p>第一步，选择一家持牌正规平台完成注册，填写基本信息并通过手机验证。第二步，选择适合的支付方式完成首次存款，新会员通常可享首存优惠加码。第三步，浏览赛事列表，选择感兴趣的赛事与盘口，输入投注金额确认即可。</p>

<div class="faq">
<h2>常见问题</h2>
<div class="faq-item">
  <div class="faq-q">Q：${keyword}安全合法吗？</div>
  <div class="faq-a">A：持有国际合法牌照、采用SSL加密技术的正规平台是安全可信的。建议选择运营多年、口碑良好的知名平台参与。</div>
</div>
<div class="faq-item">
  <div class="faq-q">Q：${keyword}最低投注金额是多少？</div>
  <div class="faq-a">A：各平台设置不同，通常最低投注额为10元人民币或等值货币，适合各类资金规模的玩家参与。</div>
</div>
<div class="faq-item">
  <div class="faq-q">Q：${keyword}平台支持哪些运动项目？</div>
  <div class="faq-a">A：主流平台覆盖足球、篮球、网球、棒球、美式足球、冰球、排球、电竞等数十种体育项目，每日提供数百场赛事盘口。</div>
</div>
</div>

</div>
<footer>© 2026 版权所有 | 本站内容仅供18岁以上成年人参考 | 请理性娱乐</footer>
</body>
</html>
"@
}

# ---- 百家樂文章模板 ----
function Get-BaccaratHTML($keyword) {
    return @"
<!DOCTYPE html>
<html lang="zh-Hans">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="robots" content="index, follow">
<title>${keyword} - 官网入口 | 正规百家乐在线娱乐平台</title>
<meta name="description" content="${keyword}，专业真人百家乐在线平台，提供AG、EVO等顶级真人荷官实时对战，多种路单分析工具，安全存提款，新会员注册即享丰厚开户礼。">
<meta name="keywords" content="${keyword},百家乐,真人百家乐,在线百家乐,百家乐玩法,百家乐技巧,AG百家乐">
<link rel="canonical" href="${BaseURL}/pages/${keyword}/">
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "${keyword} - 玩法指南与技巧分析",
  "description": "${keyword}完整玩法解析，包含规则说明、技巧分享、平台推荐等实用内容",
  "inLanguage": "zh-Hans"
}
</script>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Microsoft YaHei',sans-serif;background:#0d0d0d;color:#e0e0e0;line-height:1.8;font-size:16px}
.wrap{max-width:900px;margin:0 auto;padding:40px 20px}
h1{font-size:2rem;color:#c9a84c;margin-bottom:20px;border-bottom:2px solid #c9a84c;padding-bottom:12px}
h2{font-size:1.3rem;color:#f0d080;margin:32px 0 14px}
h3{font-size:1.1rem;color:#c9a84c;margin:20px 0 10px}
p{color:#bbb;margin-bottom:16px}
.faq{background:#161616;border:1px solid #2a2a2a;border-radius:8px;padding:24px;margin:32px 0}
.faq-item{border-bottom:1px solid #2a2a2a;padding:16px 0}
.faq-item:last-child{border-bottom:none}
.faq-q{color:#f0d080;font-weight:bold;margin-bottom:8px}
.faq-a{color:#999;font-size:.95rem}
footer{text-align:center;color:#555;font-size:.8rem;margin-top:60px;padding-top:20px;border-top:1px solid #2a2a2a}
</style>
</head>
<body>
<div class="wrap">

<h1>${keyword}</h1>

<p>${keyword}是全球最受欢迎的赌场桌牌游戏之一，以其简单易学的规则和极高的返还率深受亚洲玩家喜爱。如今通过正规在线平台，玩家可随时随地体验顶级真人荷官实时对战的刺激体验。</p>

<h2>${keyword}基本规则</h2>
<p>百家乐游戏中，玩家需在"庄家"、"闲家"或"和局"三个选项中进行投注。每局发2-3张牌，点数最接近9的一方获胜。10点牌与花牌点数为0，Ace为1点，其余牌面值即为点数，若总点数超过10则减去10计算。</p>

<h2>${keyword}常用投注策略</h2>
<p><strong>投庄策略：</strong>庄家胜率略高于闲家（约50.68%），长期投庄虽需支付5%佣金，但整体期望值相对稳定，是最常见的稳健策略。</p>
<p><strong>路单分析：</strong>利用大路、小路、大眼仔、小强路等路单工具分析历史开牌规律，寻找可能的趋势，是资深玩家常用的参考方法。</p>
<p><strong>资金管理：</strong>设定单局投注上限（建议不超过总资金的5%），严格执行止损与止盈纪律，是长期维持娱乐乐趣的关键。</p>

<h2>如何选择${keyword}平台？</h2>
<p>选择${keyword}平台时，建议优先考虑：是否持有合法经营牌照、真人游戏供应商品质（AG、EVO、WM等）、画面流畅度与延迟表现、中文客服响应速度，以及存提款的便利性与安全性。</p>

<div class="faq">
<h2>常见问题</h2>
<div class="faq-item">
  <div class="faq-q">Q：${keyword}有没有必胜技巧？</div>
  <div class="faq-a">A：百家乐属于概率游戏，没有100%必胜方法。合理的资金管理和理性的投注策略可以帮助延长娱乐时间，降低损失风险。</div>
</div>
<div class="faq-item">
  <div class="faq-q">Q：${keyword}的返还率是多少？</div>
  <div class="faq-a">A：标准百家乐中，投庄返还率约98.94%（含5%佣金），投闲返还率约98.76%，和局返还率约85.64%，整体返还率在主流桌牌游戏中属于较高水平。</div>
</div>
<div class="faq-item">
  <div class="faq-q">Q：在线${keyword}与实体赌场有什么区别？</div>
  <div class="faq-a">A：在线平台通过高清摄像头直播真实荷官发牌，游戏公正性与实体赌场一致，且具备随时可玩、存提款便捷、优惠活动多等额外优势。</div>
</div>
</div>

</div>
<footer>© 2026 版权所有 | 本站内容仅供18岁以上成年人参考 | 请理性娱乐</footer>
</body>
</html>
"@
}

# ---- 主程式 ----
$total = 0
$sitemapUrls = @()

foreach ($category in $KeywordFiles.Keys) {
    $file = $KeywordFiles[$category]
    if (!(Test-Path $file)) { Write-Host "找不到檔案: $file"; continue }

    $keywords = Get-Content $file -Encoding UTF8 | Where-Object { $_.Trim() -ne "" }
    Write-Host "處理 $category : $($keywords.Count) 個關鍵字"

    foreach ($kw in $keywords) {
        $kw = $kw.Trim()
        if ($kw -eq "") { continue }

        # 建立資料夾
        $pageDir = Join-Path $OutputDir $kw
        if (!(Test-Path $pageDir)) { New-Item -ItemType Directory -Path $pageDir -Force | Out-Null }

        # 生成 HTML
        if ($category -eq "sports") {
            $html = Get-SportsHTML $kw
        } else {
            $html = Get-BaccaratHTML $kw
        }

        # 寫入檔案
        $htmlPath = Join-Path $pageDir "index.html"
        [System.IO.File]::WriteAllText($htmlPath, $html, [System.Text.Encoding]::UTF8)

        $sitemapUrls += "$BaseURL/pages/$kw/"
        $total++
    }
}

# ---- 生成 Sitemap ----
$sitemapContent = '<?xml version="1.0" encoding="UTF-8"?>' + "`n"
$sitemapContent += '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' + "`n"
foreach ($url in $sitemapUrls) {
    $sitemapContent += "  <url><loc>$url</loc><changefreq>monthly</changefreq><priority>0.8</priority></url>`n"
}
$sitemapContent += '</urlset>'
[System.IO.File]::WriteAllText($SitemapPath, $sitemapContent, [System.Text.Encoding]::UTF8)

Write-Host ""
Write-Host "Done! Total pages: $total"
Write-Host "Sitemap: $SitemapPath"
Write-Host "Output: $OutputDir"
