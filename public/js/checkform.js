document.addEventListener('DOMContentLoaded', function() {
    const submitButton = document.querySelector('#submit-button');  // Nút submit
    const requiredFields = document.querySelectorAll('input[required], select[required], textarea[required]');  // Các trường required
    const imageFile = document.querySelector('#image-file');  // Trường ảnh
    const imageNameInput = document.querySelector('#slug_tenimg');  // Ô input slug tên ảnh
    const genreCheckboxes = document.querySelectorAll('.genre-checkbox');  // Các checkbox thể loại

    // Hàm kiểm tra form
    function checkForm() {
        let isValid = true;

        // Kiểm tra tất cả các trường input bắt buộc
        requiredFields.forEach(function(field) {
            if (!field.value.trim()) {  // Nếu giá trị của ô input trống
                isValid = false;
            }
        });

        // Kiểm tra trường ảnh
        if (imageFile && imageFile.files.length === 0 && !imageNameInput.value.trim()) {
            isValid = false;  // Nếu chưa chọn ảnh và ô slug tên ảnh trống
        }

        // Kiểm tra genre chỉ áp dụng nếu có ít nhất một checkbox thể loại
        if (genreCheckboxes.length > 0) {
            // Kiểm tra nếu không có genre nào được chọn
            const isGenreSelected = Array.from(genreCheckboxes).some(function(checkbox) {
                return checkbox.checked;
            });

            if (!isGenreSelected) {
                isValid = false;  // Nếu không có genre nào được chọn
            }
        }

        // Kích hoạt hoặc vô hiệu hóa nút dựa trên tính hợp lệ của form
        submitButton.disabled = !isValid;
    }

    // Lắng nghe sự kiện thay đổi trên các trường required
    requiredFields.forEach(function(field) {
        field.addEventListener('input', checkForm);  // Khi nhập vào các trường
    });

    // Lắng nghe sự kiện thay đổi trên trường ảnh (nếu có)
    if (imageFile) {
        imageFile.addEventListener('change', checkForm);  // Khi người dùng thay đổi ảnh
    }

    // Lắng nghe sự kiện thay đổi trên các checkbox genre
    genreCheckboxes.forEach(function(checkbox) {
        checkbox.addEventListener('change', checkForm);  // Khi người dùng thay đổi trạng thái các checkbox genre
    });

    // Kiểm tra dữ liệu form khi trang được tải
    checkForm();  // Kiểm tra form sau khi tải xong trang
});


document.addEventListener('DOMContentLoaded', function() {
    const sotapInput = document.querySelector('#slug_sotap');  // Ô input số tập
    const errorMessage = document.createElement('div');  // Tạo phần tử để hiển thị thông báo lỗi
    errorMessage.style.color = 'red';
    errorMessage.style.display = 'none';  // Lúc đầu ẩn thông báo lỗi
    sotapInput.parentNode.appendChild(errorMessage);  // Thêm thông báo lỗi vào dưới ô input

    // Hàm kiểm tra và xử lý nhập liệu
    function validateSotap(event) {
        let value = sotapInput.value.trim();

        // Kiểm tra nếu ký tự đầu tiên là số 0 thì thay bằng một chuỗi rỗng
        if (value.length > 0 && value[0] === '0') {
            value = value.substring(1);  // Loại bỏ số 0 ở đầu
            sotapInput.value = value;  // Cập nhật lại giá trị cho ô input
        }

        // Kiểm tra xem giá trị có phải là số nguyên lớn hơn 0 không
        const isValid = /^[1-9]\d*$/.test(value);  // Regex để kiểm tra số nguyên lớn hơn 0

        if (!isValid && value.length > 0) {
            // Nếu giá trị không hợp lệ, hiển thị thông báo lỗi và đổi viền thành đỏ
            errorMessage.textContent = "Vui lòng nhập một số nguyên lớn hơn 0.";
            errorMessage.style.display = 'block';  // Hiển thị thông báo lỗi
            sotapInput.style.borderColor = 'red';  // Đổi viền ô thành đỏ
        } else {
            // Nếu nhập hợp lệ, ẩn thông báo lỗi và đổi viền ô về bình thường
            errorMessage.style.display = 'none';
            sotapInput.style.borderColor = '';  // Khôi phục viền ô bình thường
        }

        // Chỉ cho phép nhập số nguyên lớn hơn 0 (xóa ký tự không phải số)
        sotapInput.value = value.replace(/[^1-9\d]/g, ''); // Loại bỏ tất cả ký tự không phải là số (ngoại trừ các chữ số từ 1 đến 9)
    }

    // Lắng nghe sự kiện khi người dùng nhập vào ô số tập
    sotapInput.addEventListener('input', validateSotap);
    
});


