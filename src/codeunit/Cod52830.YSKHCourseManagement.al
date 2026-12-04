codeunit 52830 "YSKH Course Management"
{
    procedure CheckPrice(Price: Decimal)
    begin
        if Price < 0 then
            Error(NegativePriceErr);
    end;

    procedure FilterByType(var Course: Record "YSKH Course VinhTK";
                           CourseType: Enum "YSKH VINHTK Course Type")
    begin
        Course.SetRange("Course Type", CourseType);
    end;

    var
        NegativePriceErr: Label 'Price cannot be negative.';
}
