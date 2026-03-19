-- Tạo bảng mới
create table Employee(
	id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10,2),
	hire_date date
);
-- Thêm 6 nhân viên mới
insert into Employee (full_name, department, salary, hire_date) values
('Nguyễn Văn An', 'IT', 15000000, '2023-01-10'),
('Trần Thị Bích', 'Kế toán', 12000000, '2022-05-20'),
('Lê Văn Công', 'Nhân sự', 5600000, '2021-09-15'),
('Phạm Thị Diệu', 'Marketing', 13000000, '2023-03-01'),
('Hoàng Văn Em', 'IT', 18000000, '2020-11-25'),
('Vũ Thị An', 'Kinh doanh', 14000000, '2022-07-30');

-- Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
update Employee
	set salary = salary * 1.1
	where department = 'IT';

-- Xóa nhân viên có mức lương dưới 6 triệu 
delete from Employee
	where salary < 6000000;

-- Liệt kê nhân viên có chữ "An" trong tên (không phân biệt hoa thường)
select * from Employee
	where full_name ilike '%An%';

-- Hiển thị các nhân viên có ngày làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
select * from Employee
	where hire_date between '2023-01-01' and '2023-12-31';