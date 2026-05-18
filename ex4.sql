use rikkeiclinicdb;

/*
1. định nghĩa input/output

tham số input:
- p_patient_id
- p_phone

tham số output:
- p_total_due
- p_message

loại tham số:
- in: nhận dữ liệu tra cứu
- out: trả kết quả và trạng thái

2. đề xuất 2 giải pháp

giải pháp 1:
- dùng if else để kiểm tra
- nếu có id thì tìm theo id
- nếu không có id mà có phone thì tìm theo phone
- nếu cả 2 null thì báo lỗi

giải pháp 2:
- dùng where linh hoạt

where patient_id = p_patient_id
or phone = p_phone

3. so sánh

+--------------+----------------------+----------------------+
| giải pháp    | ưu điểm             | nhược điểm           |
+--------------+----------------------+----------------------+
| cách 1       | dễ đọc, dễ debug    | code dài hơn         |
| cách 2       | code ngắn gọn       | khó đọc với người mới|
+--------------+----------------------+----------------------+

4. lựa chọn

chọn cách 1
vì logic rõ ràng và dễ kiểm soát lỗi

bước 1:
kiểm tra id và phone có cùng null không

bước 2:
nếu null cả 2 thì báo lỗi

bước 3:
nếu có id thì tìm theo id

bước 4:
nếu không có id thì tìm theo phone

bước 5:
nếu không tìm thấy thì trả về nợ = 0

bước 6:
nếu tìm thấy thì trả về tổng nợ
*/

delimiter //

create procedure getpatientdebt(
    in p_patient_id int,
    in p_phone varchar(15),
    out p_total_due decimal(18,2),
    out p_message varchar(100)
)
begin

    /*
    chặn null cả 2
    */

    if p_patient_id is null and p_phone is null then

        set p_total_due = 0;
        set p_message = 'Loi: Vui long nhap id hoac phone';

    else

        /*
        dùng case when cho dễ nhìn
        */

        case

            when p_patient_id is not null then

                select pi.total_due
                into p_total_due
                from patient_invoices pi
                join patients p
                on pi.patient_id = p.patient_id
                where p.patient_id = p_patient_id;

            when p_phone is not null then

                select pi.total_due
                into p_total_due
                from patient_invoices pi
                join patients p
                on pi.patient_id = p.patient_id
                where p.phone = p_phone;

        end case;

        /*
        kiểm tra có tìm thấy không
        */

        if p_total_due is null then

            set p_total_due = 0;
            set p_message = 'Khong tim thay benh nhan';

        else

            set p_message = 'Tra cuu thanh cong';

        end if;

    end if;

end //

delimiter ;

/*
nghiệm thu
*/

call getpatientdebt(1, null, @total_due, @message);
select @total_due, @message;

call getpatientdebt(null, '0912222333', @total_due, @message);
select @total_due, @message;

call getpatientdebt(null, null, @total_due, @message);
select @total_due, @message;

call getpatientdebt(99, null, @total_due, @message);
select @total_due, @message;