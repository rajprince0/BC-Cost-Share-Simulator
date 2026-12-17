pageextension 60561 "BCRBomCostSharesExt" extends "BOM Cost Shares"
{

    actions
    {
        addafter("BOM Cost Share Distribution_Promoted")
        {
            actionref("OpenCostShareDetails_Promoted"; OpenCostShareDetails)
            {
            }
        }
        addafter("BOM Cost Share Distribution")
        {
            action(OpenCostShareDetails)
            {
                Caption = 'Cost Share Simulator';
                Image = CalculateCost;
                ApplicationArea = Basic, Suite;
                ToolTip = 'View the cost share details for the selected item.';

                trigger OnAction()
                var
                    CostShareBuffer: Record "BCR BOM Cost Share Line" temporary;
                    CostShareLine: Page "BCR BOM Cost Share Line";
                begin
                    CostShareBuffer.Reset();
                    CostShareBuffer.SetRange("Parent Item No.", Rec."No.");

                    if CostShareBuffer.IsEmpty() then
                        BuildCostShareBuffer(CostShareBuffer, Rec."No.");

                    CostShareBuffer.Reset();
                    CostShareBuffer.SetRange("Parent Item No.", Rec."No.");

                    CostShareLine.LoadTempLines(CostShareBuffer);
                    CostShareLine.RunModal();
                end;
            }
        }
    }

    local procedure BuildCostShareBuffer(var CostShareLine: Record "BCR BOM Cost Share Line" temporary; TopItemNo: Code[20])
    var
        SourceBOMBuffer: Record "BOM Buffer" temporary;
        EntryNo: Integer;
    begin
        
        if CostShareLine.IsEmpty() then begin
            SourceBOMBuffer.Copy(Rec, true); 

            if SourceBOMBuffer.FindSet() then
                repeat
                    
                    if not ((SourceBOMBuffer."No." <> TopItemNo) and (SourceBOMBuffer."Replenishment System" = SourceBOMBuffer."Replenishment System"::Assembly)) then begin

                        CostShareLine.Init();
                        EntryNo += 1;
                        CostShareLine.Init();
                        CostShareLine."Parent Item No." := TopItemNo;
                        CostShareLine."Entry No." := EntryNo;
                        CostShareLine."Item No." := SourceBOMBuffer."No.";
                        CostShareLine.Description := SourceBOMBuffer.Description;
                        CostShareLine."Replenishment System" := SourceBOMBuffer."Replenishment System";
                        CostShareLine."Qty. per Parent" := SourceBOMBuffer."Qty. per Parent";
                        CostShareLine."Qty. per Top Item" := SourceBOMBuffer."Qty. per Top Item";
                        CostShareLine."Unit of Measure Code" := SourceBOMBuffer."Unit of Measure Code";
                        CostShareLine."Unit Cost" := SourceBOMBuffer."Unit Cost";
                        CostShareLine."Rolled-up Material Cost" := Round(CostShareLine."Unit Cost" * CostShareLine."Qty. per Top Item", 0.00001);

                        if SourceBOMBuffer.Indentation >= 2 then
                            CostShareLine.Indentation := SourceBOMBuffer.Indentation - 1
                        else
                            CostShareLine.Indentation := SourceBOMBuffer.Indentation;

                        CostShareLine.Insert();
                    end;
                until SourceBOMBuffer.Next() = 0;
        end;
    end;

}
