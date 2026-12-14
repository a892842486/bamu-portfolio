# Demo Admin
admin = User.find_or_initialize_by(email: "admin@test.com")
if admin.new_record?
  admin.password = "123456"
  admin.password_confirmation = "123456"
  admin.save!
end

# Profile
profile = Profile.find_or_initialize_by(display_name: "Bamu")
profile.assign_attributes(
  job_title: "Ruby on Rails Backend Developer",
  introduction: <<~TEXT,
    我正朝 Ruby on Rails 後端工程師方向發展，透過實作個人作品集與電商網站，累積 Rails MVC、RESTful CRUD、資料庫關聯、使用者驗證、訂單流程及 Active Storage 等開發經驗。

    持續精進程式設計能力，並將實作經驗應用於解決實際問題，期待加入開發團隊，參與產品開發與維護。
  TEXT
  contact_email: "a892842486@gmail.com"
)
profile.save!
profile_link = profile.links.find_or_initialize_by(label: "Github")
profile_link.url = "https://github.com/a892842486"
profile_link.position = 1
profile_link.save!

# Profile Links
# 依目前已確認的資料，Profile 尚未盤點出 Links，暫不新增。

# Skills
skill_names = [
  # Programming Languages
  "Ruby",
  "JavaScript",
  "TypeScript",
  "Python",

  # Frameworks
  "Ruby on Rails",
  "React",

  # Database
  "PostgreSQL",

  # Frontend
  "CSS",
  "Tailwind CSS",
  "Stimulus",

  # Build & Cross-platform
  "Vite",
  "Tauri",

  # Rails Ecosystem
  "Devise",
  "Active Storage",
  "AWS S3",
  "Action Mailer",
  "i18n",

  # Documentation
  "MkDocs"
]

skills = skill_names.each_with_index.to_h do |name, index|
  skill = Skill.find_or_initialize_by(name: name)
  skill.position = index + 1
  skill.save!
  [ name, skill ]
end

# Projects
projects_data = [
  {
    name: "Amiibo Store",
    summary: "使用 Ruby on Rails 開發的電商網站，提供商品瀏覽、購物車與訂單流程。",
    description: <<~TEXT,
      以 Ruby on Rails 開發的全端電商網站，包含會員註冊與登入、商品管理、購物車、結帳、訂單追蹤與後台管理功能。
      使用 Devise 處理使用者驗證，並透過 Active Storage 搭配 AWS S3 儲存商品圖片。
      訂單狀態使用 AASM 管理購買流程中的狀態轉換。
    TEXT
    github: "https://github.com/a892842486/amiibo-store",
    live_demo: "https://jdstore20260510.onrender.com",
    skills: [
      "Ruby", "Ruby on Rails", "JavaScript", "Tailwind CSS",
      "PostgreSQL", "Devise", "Active Storage", "AWS S3",
      "Action Mailer", "i18n"
    ],
    image_prefix: "amiibo-store",
    captions: [
      "Home Page",
      "Product Listing",
      "Product Details",
      "Shopping Cart",
      "Product Management"
    ]
  },
  {
    name: "Bamu Portfolio",
    summary: "使用 Ruby on Rails 開發的個人作品集網站，展示個人介紹與開發作品。",
    description: <<~TEXT,
      以 Ruby on Rails 開發的個人作品集網站，包含個人資料、技能與作品管理功能。
      使用 Devise 處理管理者登入，並透過 Active Storage 管理作品圖片。
      作品內容支援 Skills、Links 與圖片等資訊，並建立 Admin 後台進行內容管理。
      使用 Stimulus 實作 Skills 拖曳排序，讓技能顯示順序可以直接在後台調整。
    TEXT
    github: "https://github.com/a892842486/bamu-portfolio",
    skills: [
      "Ruby", "Ruby on Rails", "JavaScript", "Tailwind CSS",
      "PostgreSQL", "Devise", "Active Storage", "Stimulus"
    ],
    image_prefix: "bamu-portfolio",
    captions: [
      "Bamu Portfolio Home Page",
      "About Me and Technologies",
      "Portfolio Project List",
      "Amiibo Store Project Details",
      "Contact Information",
      "Project Management",
      "Profile Management",
      "Skills Management (it can drag)"
    ]
  },
  {
    name: "Reading Blog",
    summary: "以 Ruby on Rails 開發的閱讀筆記系統，支援書籍搜尋、圖片管理、資料備份與深色模式。",
    description: <<~TEXT,
    在 Bamu Portfolio 專案中擴充閱讀筆記系統，展示個人閱讀紀錄與書籍心得。
    提供書籍搜尋、Featured Readings 與閱讀筆記詳細頁面。
    建立 Admin 後台，支援閱讀資料新增、編輯、刪除，以及多張圖片上傳與管理。
    使用 Active Storage 管理圖片，並提供閱讀資料備份與還原功能。
    使用 Tailwind CSS 與 Stimulus 實作網站深色模式切換。
  TEXT
    github: "https://github.com/a892842486/bamu-portfolio",
    skills: [
      "Ruby", "Ruby on Rails", "JavaScript", "Tailwind CSS",
      "PostgreSQL", "Active Storage", "Stimulus"
    ],
    image_prefix: "reading-blog",
    captions: [
      "Reading Blog Index",
      "Reading Details",
      "Reading Search",
      "Reading Management",
      "Reading Blog Dark Mode"
    ]
  },
  {
    name: "Video Downloader",
    summary: "使用 Chrome Extension 與 Python 開發的網頁影片下載工具，支援影片偵測、多任務下載與進度管理。",
    description: <<~TEXT,
    使用 Chrome Extension Manifest V3 開發瀏覽器影片下載工具。
    透過 Chrome Native Messaging 與 Python 通訊，整合 yt-dlp 和 FFmpeg 執行影片下載及影音合併。
    支援網頁影片偵測、下載進度顯示、多任務管理、取消下載及下載紀錄管理。
  TEXT
    github: "https://github.com/a892842486/video-downloader",
    skills: [
      "JavaScript", "Python"
    ],
    image_prefix: "video-downloader",
    captions: [
      "Video Downloader Overview"
    ]
  },
  {
    name: "MkDocs Shared Notes",
    summary: "使用 MkDocs Material 建立的個人筆記網站，整理程式技術、軟體工具、工作與生活知識。",
    description: <<~TEXT,
    使用 MkDocs Material 建立個人筆記網站，並透過 GitHub Pages 部署。
    整理程式開發、Linux、軟體工具、工作與生活等不同領域的知識。
    使用 CSS 與 JavaScript 客製化網站外觀與互動功能。
    啟用 MkDocs Material 內建深色模式，並調整網站主題配色。
    以分類清楚、精簡且易於查閱為原則，持續整理與維護個人知識庫。
  TEXT
    github: "https://github.com/a892842486/shared-notes",
    live_demo: "https://a892842486.github.io/shared-notes/",
    skills: [
      "MkDocs", "CSS", "JavaScript"
    ],
    image_prefix: "mkdocs-shared-notes",
    captions: [
      "Shared Notes Home Page",
      "Shared Notes Dark Mode"
    ]
  },
  {
    name: "日常手帖",
    summary: "使用 React、TypeScript 與 Tauri 開發的跨平台個人生產力工具，整合番茄鐘、每日打卡、工作代辦、自由便籤與行事曆等功能。",
    description: <<~TEXT,
    1.主要功能：番茄鐘、每日打卡、工作代辦、自由便籤、行事曆。
    2.小工具：碼表、倒數計時(可隱藏)。
    3.紀錄：累積番茄和完成代辦會變成今日專注成果，可直觀的看看今天是怎麼過的。
    4.支援：包含台語共10種語言、15種主題、10種字體、可自訂待機顏文字。
    5.可拖移：導航欄可自由拖移，換成自己喜歡的順序。
    6.匯出：可匯出/匯入紀錄，跨裝置移動。

  TEXT
    github: "https://github.com/a892842486/daily-workspace",
    skills: [
      "JavaScript",
      "TypeScript",
      "React",
      "Vite",
      "CSS",
      "Tailwind CSS",
      "Tauri"
    ],
    image_prefix: "daily-workspace",
    captions: [
      "Calendar",
      "Countdown",
      "Free Notes",
      "Pomodoro",
      "Records",
      "Settings",
      "Stopwatch",
      "Workspace",
      "Backup"
    ]
  }
]

projects_data.each do |data|
  project = Project.find_or_initialize_by(name: data[:name])
  project.summary = data[:summary]
  project.description = data[:description]
  project.save!

  # Project Skills
  data[:skills].each_with_index do |skill_name, index|
    association = ProjectSkill.find_or_initialize_by(
      project: project,
      skill: skills.fetch(skill_name)
    )
    association.position = index + 1
    association.save!
  end

  # Project Links
  github_link = project.links.find_or_initialize_by(label: "Github")
  github_link.url = data[:github]
  github_link.position = 1
  github_link.save!

  if data[:live_demo].present?
    demo_link = project.links.find_or_initialize_by(label: "Live Demo")
    demo_link.url = data[:live_demo]
    demo_link.position = 2
    demo_link.save!
  end

  # Project Images
  data[:captions].each_with_index do |caption, index|
    project_image = project.project_images.detect do |image|
      image.caption.to_s.gsub(/\s+/, " ").strip == caption
    end

    project_image ||= project.project_images.build
    project_image.caption = caption
    project_image.position = index + 1
    project_image.save!


    image_files = Dir[Rails.root.join(
      "app/assets/images/screenshots/#{format('%02d', index + 1)}-#{data[:image_prefix]}-*"
    )]

    if image_files.any?
      image_exists =
        project_image.image.attached? &&
        project_image.image.blob.service.exist?(
          project_image.image.blob.key
        )

      unless image_exists
        project_image.image.purge if project_image.image.attached?

        File.open(image_files.first) do |file|
          project_image.image.attach(
            io: file,
            filename: File.basename(image_files.first),
            content_type: Marcel::MimeType.for(image_files.first)
          )
        end

        puts "Updated: #{File.basename(image_files.first)}"
      end
    else
      puts "Image not found: #{format('%02d', index + 1)}-#{data[:image_prefix]}-*"
    end
  end
end

puts "Portfolio seeds completed!"

# Readings
reading_notes_dir = Rails.root.join("db", "reading_notes")
readings_file = reading_notes_dir.join("readings.json")

readings_data = JSON.parse(readings_file.read)

readings_data.each do |data|
  markdown_file = reading_notes_dir.join(data["file"])
  content = markdown_file.read

  reading = Reading.find_or_initialize_by(title: data["title"])
  reading.content = content
  reading.read_at = data["read_at"]
  reading.save!

  reading.images.purge

  data["images"].to_a.each do |image_path|
    image_file = reading_notes_dir.join(image_path)

    reading.images.attach(
      io: File.open(image_file),
      filename: File.basename(image_file),
      content_type: Marcel::MimeType.for(image_file)
    )
  end

  puts "Reading imported: #{reading.title}"
end
