# jamia_website/build.ps1

$languages = @('ur', 'en', 'ar')
$langConfig = @{
    ur = @{ dir = 'rtl'; path = '' }
    en = @{ dir = 'ltr'; path = 'en' }
    ar = @{ dir = 'rtl'; path = 'ar' }
}

$t = @{
    site_title = @{
        ur = 'جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ'
        en = 'Jamia Syedna Hazrat Abu Huraira (RA)'
        ar = 'جامعة سيدنا حضرة أبو هريرة رضي الله عنه'
    }
    site_desc = @{
        ur = 'جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ ایک جامع دینی و تعلیمی مرکز ہے۔'
        en = 'Jamia Syedna Hazrat Abu Huraira (RA) is a comprehensive religious and educational center.'
        ar = 'جامعة سيدنا حضرة أبو هريرة رضي الله عنه هي مركز ديني وتعليمي شامل.'
    }
    affiliation = @{
        ur = 'ملحق: وفاق المدارس العربیہ پاکستان'
        en = 'Affiliated with: Wifaq-ul-Madaris Al-Arabia Pakistan'
        ar = 'التابع لـ: وفاق المدارس العربية باكستان'
    }
    phone_lbl = @{ ur = 'فون:'; en = 'Phone:'; ar = 'هاتف:' }
    email_lbl = @{ ur = 'ای میل:'; en = 'Email:'; ar = 'البريد:' }

    logo_h1 = @{ ur = 'جامعہ سیدنا حضرت ابو ہریرہ'; en = 'Jamia Syedna Abu Huraira'; ar = 'جامعة سيدنا أبو هريرة' }
    logo_p = @{ ur = 'رضی اللہ تعالی عنہ'; en = '(Radi Allahu Anhu)'; ar = 'رضي الله عنه' }

    nav_home = @{ ur = 'سرورق'; en = 'Home'; ar = 'الرئيسية' }
    nav_about = @{ ur = 'تعارف'; en = 'About Us'; ar = 'معلومات عنا' }
    nav_founder = @{ ur = 'بانی و سرپرست'; en = 'Founder'; ar = 'المؤسس' }
    nav_dept = @{ ur = 'شعبہ جات'; en = 'Departments'; ar = 'الأقسام' }
    nav_darul = @{ ur = 'دارالقرآن'; en = 'Dar-ul-Quran'; ar = 'دار القرآن' }
    nav_maktab = @{ ur = 'مکتب'; en = 'Maktab'; ar = 'المكتب' }
    nav_dars = @{ ur = 'درس نظامی'; en = 'Dars-e-Nizami'; ar = 'درس نظامي' }
    nav_khanqah = @{ ur = 'خانقاہ'; en = 'Khanqah'; ar = 'خانقاه' }
    nav_admiss = @{ ur = 'داخلہ'; en = 'Admissions'; ar = 'القبول' }
    nav_resid = @{ ur = 'رہائش'; en = 'Residence'; ar = 'الإقامة' }
    nav_gallery = @{ ur = 'تصاویر'; en = 'Gallery'; ar = 'معرض الصور' }
    nav_contact = @{ ur = 'رابطہ'; en = 'Contact'; ar = 'اتصل بنا' }

    phone = '03415001703'
    whatsapp = '03015165460'
    email = 'jsh.abu.huraira@gmail.com'
    address = @{
        ur = 'گلستانِ محمود غرناطہ، مظفرآباد، آزاد کشمیر'
        en = 'Gulistan-e-Mahmood Gharnata, Muzaffarabad, Azad Kashmir'
        ar = 'جولستان محمود غرناطة، مظفر أباد، أزاد كشمير'
    }
    founder_name = @{
        ur = 'حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم'
        en = 'Hazrat Mufti Mahmood-ul-Hasan Shah Masoodi (DB)'
        ar = 'حضرة المفتي محمود الحسن شاه مسعودي دامت بركاتهم'
    }
    read_more = @{ ur = 'مزید پڑھیں &larr;'; en = 'Read More &rarr;'; ar = 'اقرأ المزيد &larr;' }
    apply_now = @{ ur = 'آن لائن داخلہ'; en = 'Apply Online'; ar = 'القبول عبر الإنترنت' }
    join_now = @{ ur = 'شامل ہوں'; en = 'Join Now'; ar = 'انضم الآن' }

    footer_about_title = @{ ur = 'جامعہ سیدنا حضرت ابو ہریرہ'; en = 'Jamia Syedna Abu Huraira'; ar = 'جامعة سيدنا أبو هريرة' }
    footer_about_text = @{
        ur = 'یہ ادارہ ایک جامع دینی و تعلیمی مرکز ہے جو ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام فراہم کرتا ہے۔'
        en = 'This institution is a comprehensive religious and educational center providing both outward education and inward spiritual reform.'
        ar = 'هذه المؤسسة هي مركز ديني وتعليمي شامل يوفر التعليم الظاهر والإصلاح الروحي الباطن.'
    }
    footer_links_title = @{ ur = 'اہم روابط'; en = 'Important Links'; ar = 'روابط مهمة' }
    footer_contact_title = @{ ur = 'رابطہ معلومات'; en = 'Contact Info'; ar = 'معلومات الاتصال' }
    footer_address_lbl = @{ ur = 'پتہ:'; en = 'Address:'; ar = 'العنوان:' }
    footer_whatsapp_lbl = @{ ur = 'واٹس ایپ:'; en = 'WhatsApp:'; ar = 'واتساب:' }
    footer_rights = @{
        ur = 'جملہ حقوق محفوظ ہیں &copy; 2026'
        en = 'All Rights Reserved &copy; 2026'
        ar = 'جميع الحقوق محفوظة &copy; 2026'
    }
}

$pages = @(
    @{ id = 'index'; title_key = 'nav_home'; file = 'index.html' },
    @{ id = 'about'; title_key = 'nav_about'; file = 'about.html' },
    @{ id = 'founder'; title_key = 'nav_founder'; file = 'founder.html' },
    @{ id = 'departments'; title_key = 'nav_dept'; file = 'departments.html' },
    @{ id = 'darul-quran'; title_key = 'nav_darul'; file = 'darul-quran.html' },
    @{ id = 'maktab'; title_key = 'nav_maktab'; file = 'maktab.html' },
    @{ id = 'dars-e-nizami'; title_key = 'nav_dars'; file = 'dars-e-nizami.html' },
    @{ id = 'khanqah'; title_key = 'nav_khanqah'; file = 'khanqah.html' },
    @{ id = 'admissions'; title_key = 'nav_admiss'; file = 'admissions.html' },
    @{ id = 'residence'; title_key = 'nav_resid'; file = 'residence.html' },
    @{ id = 'gallery'; title_key = 'nav_gallery'; file = 'gallery.html' },
    @{ id = 'contact'; title_key = 'nav_contact'; file = 'contact.html' }
)

function V($key, $l) {
    if ($t.ContainsKey($key)) {
        $val = $t[$key]
        if ($val -is [hashtable]) {
            if ($val.ContainsKey($l)) { return $val[$l] }
            if ($val.ContainsKey('ur')) { return $val['ur'] }
        }
        return $val
    }
    return ""
}

function Get-BasePrefix($l) {
    if ($l -ne 'ur') { return '../' } else { return './' }
}

function Get-Navigation($currentPageId, $l) {
    $prefix = Get-BasePrefix $l
    $navHtml = "<ul>`n"
    foreach ($page in $pages) {
        $activeClass = if ($page.id -eq $currentPageId) { 'class="active"' } else { '' }
        $navHtml += "                <li><a href=`"$prefix$($page.file)`" $activeClass>$(V $page.title_key $l)</a></li>`n"
    }
    $navHtml += "            </ul>"
    return $navHtml
}

function Get-LangSwitcher($l_current, $page_filename) {
    $html = '<div class="lang-switcher">'
    $links = @{ 'ur' = 'اردو'; 'en' = 'English'; 'ar' = 'العربية' }
    foreach ($l_key in @('ur','en','ar')) {
        $l_name = $links[$l_key]
        $base_path = if ($l_current -ne 'ur') { '../' } else { './' }
        $href = if ($l_key -eq 'ur') { "$base_path$page_filename" } else { "$base_path$l_key/$page_filename" }
        $activeClass = if ($l_key -eq $l_current) { 'class="active"' } else { '' }
        $html += "<a href=`"$href`" $activeClass>$l_name</a>"
    }
    $html += '</div>'
    return $html
}

function Get-Header($pageId, $pageTitleKey, $l) {
    $isHome = ($pageId -eq 'index')
    $site_title = V 'site_title' $l
    $title = if ($isHome) { $site_title } else { "$(V $pageTitleKey $l) | $site_title" }
    $prefix = Get-BasePrefix $l
    $site_desc = V 'site_desc' $l
    
    $dir = $langConfig[$l].dir
    
    $hreflang_tags = ""
    foreach ($lc in $languages) {
        $pathStr = if ($lc -eq 'ur') { '' } else { "$lc/" }
        $pageFile = ($pages | Where-Object { $_.id -eq $pageId }).file
        $hreflang_tags += "    <link rel=`"alternate`" hreflang=`"$lc`" href=`"/$pathStr$pageFile`" />`n"
    }
    
    $affiliation = V 'affiliation' $l
    $phone_lbl = V 'phone_lbl' $l
    $phone = V 'phone' $l
    $email_lbl = V 'email_lbl' $l
    $email = V 'email' $l
    $logo_h1 = V 'logo_h1' $l
    $logo_p = V 'logo_p' $l
    $langSwitcher = Get-LangSwitcher $l ($pages | Where-Object { $_.id -eq $pageId }).file
    $nav = Get-Navigation $pageId $l

    return @"
<!DOCTYPE html>
<html lang="$l" dir="$dir">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$title</title>
    <meta name="description" content="$site_desc">
    <meta name="keywords" content="Jamia, Madrasa, Quran, Dars-e-Nizami, Education, Islam">
$hreflang_tags
    <link rel="stylesheet" href="$prefix`styles.css">
</head>
<body>

    <div class="top-bar">
        <div class="container">
            <span class="affiliation">$affiliation</span>
            <div style="display: flex; gap: 1.5rem; align-items: center;">
                <span>$phone_lbl <span dir="ltr">$phone</span></span>
                <span>$email_lbl $email</span>
                $langSwitcher
            </div>
        </div>
    </div>

    <header>
        <div class="container nav-container">
            <a href="$prefix`index.html" class="logo">
                <h1>$logo_h1</h1>
                <p>$logo_p</p>
            </a>
            
            <button class="mobile-toggle">☰</button>
            
            <nav class="main-nav">
$nav
            </nav>
        </div>
    </header>

    <main>
"@
}

function Get-Footer($l) {
    $prefix = Get-BasePrefix $l
    
    $footer_about_title = V 'footer_about_title' $l
    $footer_about_text = V 'footer_about_text' $l
    $footer_links_title = V 'footer_links_title' $l
    $nav_home = V 'nav_home' $l
    $nav_about = V 'nav_about' $l
    $nav_admiss = V 'nav_admiss' $l
    $nav_contact = V 'nav_contact' $l
    $footer_contact_title = V 'footer_contact_title' $l
    $footer_address_lbl = V 'footer_address_lbl' $l
    $address = V 'address' $l
    $phone_lbl = V 'phone_lbl' $l
    $phone = V 'phone' $l
    $whatsapp_lbl = V 'footer_whatsapp_lbl' $l
    $whatsapp = V 'whatsapp' $l
    $email_lbl = V 'email_lbl' $l
    $email = V 'email' $l
    $footer_rights = V 'footer_rights' $l
    $site_title = V 'site_title' $l

    return @"
    </main>

    <footer>
        <div class="container">
            <div class="footer-top">
                <div class="footer-col">
                    <h3>$footer_about_title</h3>
                    <p>$footer_about_text</p>
                </div>
                
                <div class="footer-col">
                    <h3>$footer_links_title</h3>
                    <ul class="footer-links" style="list-style:none;">
                        <li><a href="$prefix`index.html">$nav_home</a></li>
                        <li><a href="$prefix`about.html">$nav_about</a></li>
                        <li><a href="$prefix`admissions.html">$nav_admiss</a></li>
                        <li><a href="$prefix`contact.html">$nav_contact</a></li>
                    </ul>
                </div>
                
                <div class="footer-col">
                    <h3>$footer_contact_title</h3>
                    <ul class="footer-contact list-styled" style="list-style:none">
                        <li style="padding:0"><strong>$footer_address_lbl</strong> $address</li>
                        <li style="padding:0"><strong>$phone_lbl</strong> <span dir="ltr">$phone</span></li>
                        <li style="padding:0"><strong>$whatsapp_lbl</strong> <span dir="ltr">$whatsapp</span></li>
                        <li style="padding:0"><strong>$email_lbl</strong> $email</li>
                    </ul>
                </div>
            </div>
        </div>
        
        <div class="footer-bottom">
            <div class="container">
                <p>$footer_rights $site_title</p>
            </div>
        </div>
    </footer>

    <script src="$prefix`script.js"></script>
</body>
</html>
"@
}

function Get-PageHeader($titleKey, $l) {
    if (-not $titleKey) { return "" }
    $title = V $titleKey $l
    return @"
        <section class="page-header">
            <div class="container">
                <h1>$title</h1>
            </div>
        </section>

        <div class="container" style="padding-top: 3rem;">

"@
}

function Get-PageFooter($titleKey) {
    if (-not $titleKey) { return "" }
    return "        </div>`n"
}

function Get-ContentHome($l) {
    $prefix = Get-BasePrefix $l
    
    $hero_p_dict = @{
        ur = 'ایک جامع دینی و تعلیمی مرکز جس میں ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام موجود ہے'
        en = 'A comprehensive religious and educational center providing both outward education and inner spiritual reform.'
        ar = 'مركز ديني وتعليمي شامل يوفر التعليم الظاهر والإصلاح الروحي الباطن.'
    }
    $hero_p = $hero_p_dict[$l]
    
    $school_h_dict = @{ur = 'اسکول سسٹم'; en = 'School System'; ar = 'نظام المدرسة'}
    $school_h = $school_h_dict[$l]
    
    $school_p_dict = @{ur = 'الکتاب اسلامک ہائی سکول بمع رہائشی سہولت، جہاں بچوں اور بچیوں کے لیے علیحدہ عمارت کا انتظام ہے۔'; en = 'Al-Kitab Islamic High School with residential facilities, offering separate buildings for boys and girls.'; ar = 'مدرسة الكتاب الإسلامية الثانوية مع مرافق سكنية، توفر مباني منفصلة للبنين والبنات.'}
    $school_p = $school_p_dict[$l]
    
    $quran_h_dict = @{ur = 'دارالقرآن الکریم'; en = 'Dar-ul-Quran'; ar = 'دار القرآن الكريم'}
    $quran_h = $quran_h_dict[$l]
    
    $quran_p_dict = @{ur = 'مکمل دینی ماحول میں ناظرہ اور حفظ القرآن کا قیام بمع بہترین رہائشی نظام۔'; en = 'Nazira and Hifz-ul-Quran in a complete religious environment with the best residential system.'; ar = 'ناظرة وحفظ القرآن في بيئة دينية كاملة مع أفضل نظام سكني.'}
    $quran_p = $quran_p_dict[$l]
    
    $dars_h_dict = @{ur = 'درس نظامی'; en = 'Dars-e-Nizami'; ar = 'درس نظامي'}
    $dars_h = $dars_h_dict[$l]
    
    $dars_p_dict = @{ur = 'اولیٰ تا دورہ حدیث (ملحق وفاق المدارس العربیہ پاکستان) جس میں ملک بھر سے طلبہ شریک ہوتے ہیں۔'; en = 'From Ula to Daura-e-Hadith (affiliated with Wifaq-ul-Madaris), with students participating from all over the country.'; ar = 'من أولى إلى دورة حديث (تابع لوفاق المدارس) حيث يشارك الطلاب من جميع أنحاء البلاد.'}
    $dars_p = $dars_p_dict[$l]
    
    $dept_title_dict = @{ur = 'ہمارے نمایاں شعبہ جات'; en = 'Our Featured Departments'; ar = 'أقسامنا المميزة'}
    $dept_title = $dept_title_dict[$l]
    
    $khanqah_title_dict = @{ur = 'خانقاہ و شعبہ تزکیہ'; en = 'Khanqah & Tazkiyah Dept'; ar = 'خانقاه وقسم التزكية'}
    $khanqah_title = $khanqah_title_dict[$l]
    
    $founder_name = V 'founder_name' $l
    $khanqah_p_dict = @{
        ur = "بانی جامعہ $founder_name کی سرپرستی میں انفرادی اصلاح اور روحانی تربیت کا باقاعدہ نظام"
        en = "Regular system of individual reform and spiritual training under the supreme supervision of $founder_name"
        ar = "نظام منتظم للإصلاح الفردي والتدريب الروحي تحت إشراف $founder_name"
    }
    $khanqah_p = $khanqah_p_dict[$l]
    
    $site_title = V 'site_title' $l
    $apply_now = V 'apply_now' $l
    $read_more = V 'read_more' $l
    $join_now = V 'join_now' $l

    return @"
        <section class="hero" id="home">
            <div class="quran-verse">بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ</div>
            <h2>$site_title</h2>
            <p>$hero_p</p>
            <div class="btn-group">
                <a href="$prefix`admissions.html" class="btn">$apply_now</a>
                <a href="$prefix`about.html" class="btn btn-outline">$read_more</a>
            </div>
        </section>

        <section class="container">
            <div class="section-title">
                <h2>$dept_title</h2>
            </div>
            
            <div class="grid grid-3">
                <div class="card icon-box">
                    <div class="icon"><div>ﷺ</div></div>
                    <h3>$school_h</h3>
                    <p>$school_p</p>
                    <a href="$prefix`departments.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">$read_more</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon"><div>📖</div></div>
                    <h3>$quran_h</h3>
                    <p>$quran_p</p>
                    <a href="$prefix`darul-quran.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">$read_more</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon"><div>📚</div></div>
                    <h3>$dars_h</h3>
                    <p>$dars_p</p>
                    <a href="$prefix`dars-e-nizami.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">$read_more</a>
                </div>
            </div>
        </section>

        <section class="details-banner container">
            <div style="position: relative; z-index: 2">
                <h2 style="color: var(--col-gold); font-size: 2.5rem; margin-bottom: 2rem;">$khanqah_title</h2>
                <p style="font-size: 1.25rem; max-width: 800px; margin: 0 auto 2.5rem;">$khanqah_p</p>
                <a href="$prefix`khanqah.html" class="btn" style="background:var(--col-white); color:var(--col-green)!important;">$join_now</a>
            </div>
        </section>
"@
}

function Get-ContentAbout($l) {
    $site_title = V 'site_title' $l
    $site_desc = V 'site_desc' $l
    return @"
        <div class="card" style="margin-bottom: 3rem;">
            <h2>$site_title</h2>
            <p style="font-size: 1.15rem; margin-top: 1rem; line-height: 2">$site_desc</p>
        </div>
"@
}

function Get-ContentGeneric($l, $titleKey) {
    if (-not $titleKey) { return "" }
    $title = V $titleKey $l
    return @"
        <div class="card" style="margin-bottom: 3rem;">
            <h2>$title</h2>
            <p>Content for $title varies based on translations (not fully implemented in boilerplate).</p>
        </div>
"@
}

Write-Host "Generating HTML files..."

foreach ($l in $languages) {
    $dirConfig = $langConfig[$l]
    $dirPath = if ($dirConfig.path) { "./$($dirConfig.path)" } else { "." }
    
    if ($dirConfig.path -and -not (Test-Path -Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath | Out-Null
    }

    foreach ($page in $pages) {
        $pageId = $page.id
        $titleKey = if ($pageId -eq 'index') { $null } else { $page.title_key }
        
        $headerStr = Get-Header $pageId $titleKey $l
        $pageHeaderStr = Get-PageHeader $titleKey $l
        
        $contentBlock = ""
        if ($pageId -eq 'index') {
            $contentBlock = Get-ContentHome $l
        } elseif ($pageId -eq 'about') {
            $contentBlock = Get-ContentAbout $l
        } else {
            $contentBlock = Get-ContentGeneric $l $titleKey
        }
        
        $pageFooterStr = Get-PageFooter $titleKey
        $footerStr = Get-Footer $l
        
        $html = $headerStr + $pageHeaderStr + $contentBlock + $pageFooterStr + $footerStr
        
        $filePath = "$dirPath/$($page.file)"
        [System.IO.File]::WriteAllText($filePath, $html, [System.Text.Encoding]::UTF8)
        
        Write-Host "Created/Updated: $filePath"
    }
}

Write-Host "Website generation complete!"
