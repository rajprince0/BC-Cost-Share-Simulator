page 60509 "BCR BOM Cost Share Line"
{
    ApplicationArea = All;
    Caption = 'Cost Share Simulator';
    PageType = List;
    SourceTable = "BCR BOM Cost Share Line";
    SourceTableTemporary = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Replenishment System"; Rec."Replenishment System")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    ToolTip = 'Specifies the value of the Replenishment System field.', Comment = '%';
                    visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.', Comment = '%';
                }
                field("Qty. per Parent"; Rec."Qty. per Parent")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    DecimalPlaces = 0 : 5;
                    ToolTip = 'Specifies the value of the Qty. per Parent field.', Comment = '%';
                }
                field("Qty. per Top Item"; Rec."Qty. per Top Item")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    DecimalPlaces = 0 : 5;
                    ToolTip = 'Specifies the value of the Qty. per Top Item field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    DecimalPlaces = 0 : 5;
                    ToolTip = 'Specifies the value of the Unit Cost field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        CalcRolledUpMaterialCost();
                        Rec.Modify(false);
                        UpdateParentTotal();
                    end;
                }
                field("Rolled-up Material Cost"; Rec."Rolled-up Material Cost")
                {
                    ApplicationArea = Basic, Suite;
                    StyleExpr = RowStyle;
                    DecimalPlaces = 0 : 5;
                    ToolTip = 'Specifies the value of the Rolled-up Material Cost field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }

            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Indentation = 0 then
            RowStyle := 'Strong'
        else
            RowStyle := 'Standard';

        IsChildLine := Rec.Indentation <> 0;
    end;

    procedure LoadTempLines(var TempCostShareLine: Record "BCR BOM Cost Share Line" temporary)
    begin
        Rec.Copy(TempCostShareLine, true);
    end;

    local procedure UpdateParentTotal()
    var
        TempLine: Record "BCR BOM Cost Share Line" temporary;
        TotalCost: Decimal;
    begin
        Clear(TotalCost);

        TempLine.Copy(Rec, true);
        TempLine.Reset();
        TempLine.SetRange("Parent Item No.", Rec."Parent Item No.");
        TempLine.SetFilter(Indentation, '>%1', 0);

        if TempLine.FindSet() then
            repeat
                if TempLine."Entry No." = Rec."Entry No." then
                    TotalCost += Rec."Rolled-up Material Cost"
                else
                    TotalCost += TempLine."Rolled-up Material Cost";
            until TempLine.Next() = 0;

        TempLine.Reset();
        TempLine.SetRange("Parent Item No.", Rec."Parent Item No.");
        TempLine.SetRange(Indentation, 0);

        if TempLine.FindFirst() then begin
            TempLine."Unit Cost" := Round(TotalCost, 0.00001);
            TempLine."Rolled-up Material Cost" := Round(TotalCost, 0.00001);
            TempLine.Modify(false);
        end;

        CurrPage.Update(false);
    end;

    local procedure CalcRolledUpMaterialCost()
    begin
        Rec."Rolled-up Material Cost" := Round(Rec."Unit Cost" * Rec."Qty. per Top Item", 0.00001);
    end;

    var
        RowStyle: Text;
        IsChildLine: Boolean;
}
