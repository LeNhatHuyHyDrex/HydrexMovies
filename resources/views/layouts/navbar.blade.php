<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link id="theme-css" rel="stylesheet" href='{{ asset('css/admin.css') }}' />
<link id="theme-css" rel="stylesheet" href='{{ asset('css/switch_color_admin.css') }}' />
<style>
  /* Lớp mặc định để ngăn nháy nền */
html {
    opacity: 0; /* Bắt đầu ẩn nội dung */
    transition: opacity 0.3s ease; /* Hiệu ứng mờ dần */
}

/* Hiển thị nội dung khi trang đã tải */
html.loaded {
    opacity: 1;
}


/* Nút nguồn mặc định */
#power-toggle i {
    color: #020202; /* Màu đỏ mặc định */
    transition: color 0.3s ease, background-color 0.3s ease; /* Hiệu ứng chuyển màu */
    border-radius: 50%; /* Bo tròn biểu tượng */
    padding: 10px; /* Khoảng cách bên trong để tạo hình tròn */
}

/* Nút nguồn khi bị vô hiệu hóa */
#power-toggle i.disabled {
    background-color: #999; /* Màu xám khi bị vô hiệu hóa */
    color: #000000; /* Màu xám khi bị vô hiệu hóa */
}

</style>

<nav class="navbar navbar-expand-lg navbar-custom">
  <div class="container-fluid d-flex justify-content-between"> 
    <a class="navbar-brand" href="{{route('home')}}">Control Panel</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link" href="{{route('category.create')}}">Danh mục phim</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('genre.create')}}">Thể Loại</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('country.create')}}">Quốc gia</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('movie.create')}}">Phim</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('episode.create')}}">Tập phim</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('customer_package.create')}}">Gói phim</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('customer.index')}}">Khách hàng</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="{{route('notification.index')}}">Thông báo</a>
        </li>
      </ul>
    </div>
    <div class="theme-toggle">
      <span id="theme-label"></span>
      <div id="theme-switch" class="toggle">
          <div class="toggle-handle sun"></div>
      </div>
      <button id="power-toggle" class="btn btn-icon">
        <i class="fas fa-power-off"></i>
    </button>
  </div>
  </div>
</nav>
<script>
document.addEventListener("DOMContentLoaded", function () {
    const themeSwitch = document.getElementById("theme-switch");
    const themeLabel = document.getElementById("theme-label");
    const powerToggle = document.getElementById("power-toggle");
    const themeLink = document.getElementById("theme-css");

    // Lấy trạng thái từ localStorage
    let isDarkMode = localStorage.getItem("theme") === "dark";
    let isPowerEnabled = localStorage.getItem("power") !== "off";

    // Khôi phục trạng thái khi tải trang
    function restoreTheme() {
        if (!isPowerEnabled) {
            themeLink.href = ""; // Không dùng CSS nào
            themeSwitch.classList.add("disabled");
            themeLabel.textContent = "Vô hiệu";
            themeLabel.style.color = "#999";
            powerToggle.querySelector("i").classList.add("disabled"); // Đổi màu icon nút nguồn
        } else {
            themeSwitch.classList.remove("disabled");
            powerToggle.querySelector("i").classList.remove("disabled"); // Khôi phục màu icon

            if (isDarkMode) {
                themeSwitch.classList.add("active");
                themeSwitch.querySelector(".toggle-handle").classList.remove("sun");
                themeSwitch.querySelector(".toggle-handle").classList.add("moon");
                themeLabel.textContent = "";
                themeLabel.style.color = "#fff";
                themeLink.href = '{{ asset('css/admin-red_black.css') }}?v={{ time() }}"';
            } else {
                themeSwitch.classList.remove("active");
                themeSwitch.querySelector(".toggle-handle").classList.remove("moon");
                themeSwitch.querySelector(".toggle-handle").classList.add("sun");
                themeLabel.textContent = "";
                themeLabel.style.color = "#000";
                themeLink.href = '{{ asset('css/admin.css') }}?v={{ time() }}"';
            }
        }
    }

    // Gọi restoreTheme khi DOM sẵn sàng
    restoreTheme();

    // Xử lý khi nút gạt được nhấn
    themeSwitch.addEventListener("click", function () {
        if (!isPowerEnabled) return;

        isDarkMode = !isDarkMode;
        localStorage.setItem("theme", isDarkMode ? "dark" : "light"); // Lưu trạng thái vào localStorage
        restoreTheme();
    });

    // Xử lý khi nút "Công tắt nguồn" được nhấn
    powerToggle.addEventListener("click", function () {
        isPowerEnabled = !isPowerEnabled;
        localStorage.setItem("power", isPowerEnabled ? "on" : "off"); // Lưu trạng thái vào localStorage
        restoreTheme(); // Khôi phục hoặc vô hiệu hóa giao diện
    });
});

document.addEventListener("DOMContentLoaded", function () {
    document.documentElement.classList.add("loaded"); // Hiển thị nội dung sau khi tải
});


</script>
<script src="{{ asset('js/checkform.js') }}"></script>