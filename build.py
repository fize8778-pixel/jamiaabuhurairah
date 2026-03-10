# -*- coding: utf-8 -*-
import os

languages = ['ur', 'en', 'ar']
lang_config = {
    'ur': {'dir': 'rtl', 'path': '', 'code': 'ur'},
    'en': {'dir': 'ltr', 'path': 'en', 'code': 'en'},
    'ar': {'dir': 'rtl', 'path': 'ar', 'code': 'ar'}
}

# Master translation dictionary
t = {
    'site_title': {
        'ur': 'جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ',
        'en': 'Jamia Syedna Hazrat Abu Huraira (RA)',
        'ar': 'جامعة سيدنا حضرة أبو هريرة رضي الله عنه'
    },
    'site_desc': {
        'ur': 'جامعہ سیدنا حضرت ابو ہریرہ رضی اللہ تعالی عنہ ایک جامع دینی و تعلیمی مرکز ہے۔',
        'en': 'Jamia Syedna Hazrat Abu Huraira (RA) is a comprehensive religious and educational center.',
        'ar': 'جامعة سيدنا حضرة أبو هريرة رضي الله عنه هي مركز ديني وتعليمي شامل.'
    },
    'affiliation': {
        'ur': 'ملحق: وفاق المدارس العربیہ پاکستان',
        'en': 'Affiliated with: Wifaq-ul-Madaris Al-Arabia Pakistan',
        'ar': 'التابع لـ: وفاق المدارس العربية باكستان'
    },
    'phone_lbl': {'ur': 'فون:', 'en': 'Phone:', 'ar': 'هاتف:'},
    'email_lbl': {'ur': 'ای میل:', 'en': 'Email:', 'ar': 'البريد:'},
    
    'logo_h1': {'ur': 'جامعہ سیدنا حضرت ابو ہریرہ', 'en': 'Jamia Syedna Abu Huraira', 'ar': 'جامعة سيدنا أبو هريرة'},
    'logo_p': {'ur': 'رضی اللہ تعالی عنہ', 'en': '(Radi Allahu Anhu)', 'ar': 'رضي الله عنه'},

    # Nav links
    'nav_home': {'ur': 'سرورق', 'en': 'Home', 'ar': 'الرئيسية'},
    'nav_about': {'ur': 'تعارف', 'en': 'About Us', 'ar': 'معلومات عنا'},
    'nav_founder': {'ur': 'بانی و سرپرست', 'en': 'Founder', 'ar': 'المؤسس'},
    'nav_dept': {'ur': 'شعبہ جات', 'en': 'Departments', 'ar': 'الأقسام'},
    'nav_darul': {'ur': 'دارالقرآن', 'en': 'Dar-ul-Quran', 'ar': 'دار القرآن'},
    'nav_maktab': {'ur': 'مکتب', 'en': 'Maktab', 'ar': 'المكتب'},
    'nav_dars': {'ur': 'درس نظامی', 'en': 'Dars-e-Nizami', 'ar': 'درس نظامي'},
    'nav_khanqah': {'ur': 'خانقاہ', 'en': 'Khanqah', 'ar': 'خانقاه'},
    'nav_admiss': {'ur': 'داخلہ', 'en': 'Admissions', 'ar': 'القبول'},
    'nav_resid': {'ur': 'رہائش', 'en': 'Residence', 'ar': 'الإقامة'},
    'nav_gallery': {'ur': 'تصاویر', 'en': 'Gallery', 'ar': 'معرض الصور'},
    'nav_contact': {'ur': 'رابطہ', 'en': 'Contact', 'ar': 'اتصل بنا'},

    # common data
    'phone': '03415001703',
    'whatsapp': '03015165460',
    'email': 'jsh.abu.huraira@gmail.com',
    'address': {
        'ur': 'گلستانِ محمود غرناطہ، مظفرآباد، آزاد کشمیر',
        'en': 'Gulistan-e-Mahmood Gharnata, Muzaffarabad, Azad Kashmir',
        'ar': 'جولستان محمود غرناطة، مظفر أباد، أزاد كشمير'
    },
    'founder_name': {
        'ur': 'حضرت مفتی محمود الحسن شاہ مسعودی صاحب دامت برکاتہم',
        'en': 'Hazrat Mufti Mahmood-ul-Hasan Shah Masoodi (DB)',
        'ar': 'حضرة المفتي محمود الحسن شاه مسعودي دامت بركاتهم'
    },
    'read_more': {'ur': 'مزید پڑھیں &larr;', 'en': 'Read More &rarr;', 'ar': 'اقرأ المزيد &larr;'},
    'apply_now': {'ur': 'آن لائن داخلہ', 'en': 'Apply Online', 'ar': 'القبول عبر الإنترنت'},
    'join_now': {'ur': 'شامل ہوں', 'en': 'Join Now', 'ar': 'انضم الآن'},

    # Footer
    'footer_about_title': {'ur': 'جامعہ سیدنا حضرت ابو ہریرہ', 'en': 'Jamia Syedna Abu Huraira', 'ar': 'جامعة سيدنا أبو هريرة'},
    'footer_about_text': {
        'ur': 'یہ ادارہ ایک جامع دینی و تعلیمی مرکز ہے جو ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام فراہم کرتا ہے۔',
        'en': 'This institution is a comprehensive religious and educational center providing both outward education and inward spiritual reform.',
        'ar': 'هذه المؤسسة هي مركز ديني وتعليمي شامل يوفر التعليم الظاهر والإصلاح الروحي الباطن.'
    },
    'footer_links_title': {'ur': 'اہم روابط', 'en': 'Important Links', 'ar': 'روابط مهمة'},
    'footer_contact_title': {'ur': 'رابطہ معلومات', 'en': 'Contact Info', 'ar': 'معلومات الاتصال'},
    'footer_address_lbl': {'ur': 'پتہ:', 'en': 'Address:', 'ar': 'العنوان:'},
    'footer_whatsapp_lbl': {'ur': 'واٹس ایپ:', 'en': 'WhatsApp:', 'ar': 'واتساب:'},
    'footer_rights': {
        'ur': 'جملہ حقوق محفوظ ہیں &copy; 2026',
        'en': 'All Rights Reserved &copy; 2026',
        'ar': 'جميع الحقوق محفوظة &copy; 2026'
    },
}

pages = [
    {'id': 'index', 'title_key': 'nav_home', 'file': 'index.html'},
    {'id': 'about', 'title_key': 'nav_about', 'file': 'about.html'},
    {'id': 'founder', 'title_key': 'nav_founder', 'file': 'founder.html'},
    {'id': 'departments', 'title_key': 'nav_dept', 'file': 'departments.html'},
    {'id': 'darul-quran', 'title_key': 'nav_darul', 'file': 'darul-quran.html'},
    {'id': 'maktab', 'title_key': 'nav_maktab', 'file': 'maktab.html'},
    {'id': 'dars-e-nizami', 'title_key': 'nav_dars', 'file': 'dars-e-nizami.html'},
    {'id': 'khanqah', 'title_key': 'nav_khanqah', 'file': 'khanqah.html'},
    {'id': 'admissions', 'title_key': 'nav_admiss', 'file': 'admissions.html'},
    {'id': 'residence', 'title_key': 'nav_resid', 'file': 'residence.html'},
    {'id': 'gallery', 'title_key': 'nav_gallery', 'file': 'gallery.html'},
    {'id': 'contact', 'title_key': 'nav_contact', 'file': 'contact.html'}
]

def v(key, l):
    """Helper to get value for a specific language"""
    val = t.get(key)
    if isinstance(val, dict):
        return val.get(l, val.get('ur', ''))
    return val

def get_base_prefix(l):
    return '../' if l != 'ur' else './'

def get_navigation(current_page_id, l):
    prefix = get_base_prefix(l)
    nav_html = '<ul>\n'
    for page in pages:
        active_class = 'class="active"' if page['id'] == current_page_id else ''
        nav_html += f'                <li><a href="{prefix}{page["file"]}" {active_class}>{v(page["title_key"], l)}</a></li>\n'
    nav_html += '            </ul>'
    return nav_html

def get_lang_switcher(l_current, page_filename):
    html = '<div class="lang-switcher">'
    links = {
        'ur': 'اردو',
        'en': 'English',
        'ar': 'العربية'
    }
    for l_key, l_name in links.items():
        base_path = '../' if l_current != 'ur' else './'
        if l_key == 'ur':
            href = f"{base_path}{page_filename}"
        else:
            href = f"{base_path}{l_key}/{page_filename}"
            
        active = 'class="active"' if l_key == l_current else ''
        html += f'<a href="{href}" {active}>{l_name}</a>'
    html += '</div>'
    return html

def get_header(page_id, page_title_key, l):
    is_home = (page_id == 'index')
    title = v('site_title', l) if is_home else f"{v(page_title_key, l)} | {v('site_title', l)}"
    prefix = get_base_prefix(l)
    
    # SEO hreflang tags
    hreflang_tags = ""
    for lc in languages:
        path = '' if lc == 'ur' else f'{lc}/'
        # Domain placeholder for valid absolute URLs required by hreflang (using a dummy or relative)
        hreflang_tags += f'    <link rel="alternate" hreflang="{lc}" href="/{path}{pages[next(i for i,p in enumerate(pages) if p["id"] == page_id)]["file"]}" />\n'
    
    return f"""<!DOCTYPE html>
<html lang="{l}" dir="{lang_config[l]['dir']}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{title}</title>
    <meta name="description" content="{v('site_desc', l)}">
    <meta name="keywords" content="Jamia, Madrasa, Quran, Dars-e-Nizami, Education, Islam">
{hreflang_tags}
    <link rel="stylesheet" href="{prefix}styles.css">
</head>
<body>

    <div class="top-bar">
        <div class="container">
            <span class="affiliation">{v('affiliation', l)}</span>
            <div style="display: flex; flex-wrap: wrap; justify-content: center; gap: 1.5rem; align-items: center;">
                <span>{v('phone_lbl', l)} <span dir="ltr">{v('phone', l)}</span></span>
                <span>{v('email_lbl', l)} {v('email', l)}</span>
                {get_lang_switcher(l, pages[next(i for i,p in enumerate(pages) if p['id'] == page_id)]['file'])}
            </div>
        </div>
    </div>

    <header>
        <div class="container nav-container">
            <a href="{prefix}index.html" class="logo">
                <h1>{v('logo_h1', l)}</h1>
                <p>{v('logo_p', l)}</p>
            </a>
            
            <button class="mobile-toggle">☰</button>
            
            <nav class="main-nav">
{get_navigation(page_id, l)}
            </nav>
        </div>
    </header>

    <main>
"""

def get_footer(l):
    prefix = get_base_prefix(l)
    return f"""    </main>

    <footer>
        <div class="container">
            <div class="footer-top">
                <div class="footer-col">
                    <h3>{v('footer_about_title', l)}</h3>
                    <p>{v('footer_about_text', l)}</p>
                </div>
                
                <div class="footer-col">
                    <h3>{v('footer_links_title', l)}</h3>
                    <ul class="footer-links" style="list-style:none;">
                        <li><a href="{prefix}index.html">{v('nav_home', l)}</a></li>
                        <li><a href="{prefix}about.html">{v('nav_about', l)}</a></li>
                        <li><a href="{prefix}admissions.html">{v('nav_admiss', l)}</a></li>
                        <li><a href="{prefix}contact.html">{v('nav_contact', l)}</a></li>
                    </ul>
                </div>
                
                <div class="footer-col">
                    <h3>{v('footer_contact_title', l)}</h3>
                    <ul class="footer-contact list-styled" style="list-style:none">
                        <li style="padding:0"><strong>{v('footer_address_lbl', l)}</strong> {v('address', l)}</li>
                        <li style="padding:0"><strong>{v('phone_lbl', l)}</strong> <span dir="ltr">{v('phone', l)}</span></li>
                        <li style="padding:0"><strong>{v('footer_whatsapp_lbl', l)}</strong> <span dir="ltr">{v('whatsapp', l)}</span></li>
                        <li style="padding:0"><strong>{v('email_lbl', l)}</strong> {v('email', l)}</li>
                    </ul>
                </div>
            </div>
        </div>
        
        <div class="footer-bottom">
            <div class="container">
                <p>{v('footer_rights', l)} {v('site_title', l)}</p>
            </div>
        </div>
    </footer>

    <script src="{prefix}script.js"></script>
</body>
</html>"""

def get_page_header(title_key, l):
    if not title_key: return ""
    return f"""        <section class="page-header">
            <div class="container">
                <h1>{v(title_key, l)}</h1>
            </div>
        </section>

        <div class="container" style="padding-top: 3rem;">
"""

def get_page_footer(title_key):
    if not title_key: return ""
    return "        </div>\n"

def get_content_home(l):
    prefix = get_base_prefix(l)
    hero_p = {
        'ur': 'ایک جامع دینی و تعلیمی مرکز جس میں ظاہری تعلیم اور باطنی اصلاح دونوں کا مکمل نظام موجود ہے',
        'en': 'A comprehensive religious and educational center providing both outward education and inner spiritual reform.',
        'ar': 'مركز ديني وتعليمي شامل يوفر التعليم الظاهر والإصلاح الروحي الباطن.'
    }
    school_h = {'ur': 'اسکول سسٹم', 'en': 'School System', 'ar': 'نظام المدرسة'}
    school_p = {'ur': 'الکتاب اسلامک ہائی سکول بمع رہائشی سہولت، جہاں بچوں اور بچیوں کے لیے علیحدہ عمارت کا انتظام ہے۔', 'en': 'Al-Kitab Islamic High School with residential facilities, offering separate buildings for boys and girls.', 'ar': 'مدرسة الكتاب الإسلامية الثانوية مع مرافق سكنية، توفر مباني منفصلة للبنين والبنات.'}
    quran_h = {'ur': 'دارالقرآن الکریم', 'en': 'Dar-ul-Quran', 'ar': 'دار القرآن الكريم'}
    quran_p = {'ur': 'مکمل دینی ماحول میں ناظرہ اور حفظ القرآن کا قیام بمع بہترین رہائشی نظام۔', 'en': 'Nazira and Hifz-ul-Quran in a complete religious environment with the best residential system.', 'ar': 'ناظرة وحفظ القرآن في بيئة دينية كاملة مع أفضل نظام سكني.'}
    dars_h = {'ur': 'درس نظامی', 'en': 'Dars-e-Nizami', 'ar': 'درس نظامي'}
    dars_p = {'ur': 'اولیٰ تا دورہ حدیث (ملحق وفاق المدارس العربیہ پاکستان) جس میں ملک بھر سے طلبہ شریک ہوتے ہیں۔', 'en': 'From Ula to Daura-e-Hadith (affiliated with Wifaq-ul-Madaris), with students participating from all over the country.', 'ar': 'من أولى إلى دورة حديث (تابع لوفاق المدارس) حيث يشارك الطلاب من جميع أنحاء البلاد.'}
    dept_title = {'ur': 'ہمارے نمایاں شعبہ جات', 'en': 'Our Featured Departments', 'ar': 'أقسامنا المميزة'}
    khanqah_title = {'ur': 'خانقاہ و شعبہ تزکیہ', 'en': 'Khanqah & Tazkiyah Dept', 'ar': 'خانقاه وقسم التزكية'}
    khanqah_p = {'ur': f"بانی جامعہ {v('founder_name', l)} کی سرپرستی میں انفرادی اصلاح اور روحانی تربیت کا باقاعدہ نظام", 'en': f"Regular system of individual reform and spiritual training under the supreme supervision of {v('founder_name', l)}", 'ar': f"نظام منتظم للإصلاح الفردي والتدريب الروحي تحت إشراف {v('founder_name', l)}"}

    return f"""
        <section class="hero" id="home">
            <div class="quran-verse">بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ</div>
            <h2>{v('site_title', l)}</h2>
            <p>{hero_p[l]}</p>
            <div class="btn-group">
                <a href="{prefix}admissions.html" class="btn">{v('apply_now', l)}</a>
                <a href="{prefix}about.html" class="btn btn-outline">{v('read_more', l)}</a>
            </div>
        </section>

        <section class="container">
            <div class="section-title">
                <h2>{dept_title[l]}</h2>
            </div>
            
            <div class="grid grid-3">
                <div class="card icon-box">
                    <div class="icon"><div>ﷺ</div></div>
                    <h3>{school_h[l]}</h3>
                    <p>{school_p[l]}</p>
                    <a href="{prefix}departments.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">{v('read_more', l)}</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon"><div>📖</div></div>
                    <h3>{quran_h[l]}</h3>
                    <p>{quran_p[l]}</p>
                    <a href="{prefix}darul-quran.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">{v('read_more', l)}</a>
                </div>
                
                <div class="card icon-box">
                    <div class="icon"><div>📚</div></div>
                    <h3>{dars_h[l]}</h3>
                    <p>{dars_p[l]}</p>
                    <a href="{prefix}dars-e-nizami.html" style="display:inline-block; margin-top:1rem; font-weight:bold;">{v('read_more', l)}</a>
                </div>
            </div>
        </section>

        <section class="details-banner container">
            <div style="position: relative; z-index: 2">
                <h2 style="color: var(--col-gold); font-size: 2.5rem; margin-bottom: 2rem;">{khanqah_title[l]}</h2>
                <p style="font-size: 1.25rem; max-width: 800px; margin: 0 auto 2.5rem;">{khanqah_p[l]}</p>
                <a href="{prefix}khanqah.html" class="btn" style="background:var(--col-white); color:var(--col-green)!important;">{v('join_now', l)}</a>
            </div>
        </section>
"""

# Very simplified content blocks for other pages, but sufficient to show structure
def get_content_about(l):
    return f"""
        <div class="card" style="margin-bottom: 3rem;">
            <h2>{v('site_title', l)}</h2>
            <p style="font-size: 1.15rem; margin-top: 1rem;">{v('site_desc', l)}</p>
        </div>
    """

def get_content_generic(l, title_key):
    return f"""
        <div class="card" style="margin-bottom: 3rem;">
            <h2>{v(title_key, l)}</h2>
            <p>Content for {v(title_key, l)} goes here.</p>
        </div>
    """

content_generators = {
    'index': get_content_home,
    'about': get_content_about,
    # mapping other pages dynamically below
}

print("Generating HTML files...")

for l in languages:
    # Create directory if needed
    dir_path = lang_config[l]['path']
    if dir_path and not os.path.exists(dir_path):
        os.makedirs(dir_path)

    for page in pages:
        page_id = page['id']
        title_key = None if page_id == 'index' else page['title_key']
        
        header_str = get_header(page_id, title_key, l)
        page_header_str = get_page_header(title_key, l)
        
        # Generator
        if page_id in content_generators:
            content_block = content_generators[page_id](l)
        else:
            content_block = get_content_generic(l, title_key)
            
        page_footer_str = get_page_footer(title_key)
        footer_str = get_footer(l)
        
        html = header_str + page_header_str + content_block + page_footer_str + footer_str
        
        file_path = os.path.join(dir_path, page['file']) if dir_path else page['file']
        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(html)
            
        print(f"Created/Updated: {file_path}")

print("Website generation complete!")
