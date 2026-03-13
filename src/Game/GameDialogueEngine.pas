(*

ElektroMania 0.90 BETA
----------------------

Basic RPG-style dialogue system

*)

unit GameDialogueEngine;

interface

uses System.SysUtils;

const
  TARGET_FLAGS_GOTO_NODE           = 1;
  TARGET_FLAGS_END_DIALOGUE        = 2;
  CONDITION_OPERATOR_EQUALS        = 100;
  CONDITION_OPERATOR_NOT_EQUALS    = 101;
  CONDITION_OPERATOR_MORE          = 102;
  CONDITION_OPERATOR_MORE_OR_EQUAL = 103;
  CONDITION_OPERATOR_LESS          = 104;
  CONDITION_OPERATOR_LESS_OR_EQUAL = 105;
  CONDITION_OPERATOR_NOT           = 106;

type
  TCondition = record
    ConditionField:    integer;
    ConditionOperator: integer;
    ConditionValue:    string;
  end;

  TPlayerResponse = record
    responsetext: string;
    conditions:   array of TCondition;
    conditioncnt: integer;
    TargetNode:   string;
    TargetFlags:  integer;

  end;

type
  TDialogueNode = record
    NodeName:      string;
    NPCTextMale:   string;
    NPCTextFemale: string;
    Responses:     array of TPlayerResponse;
    responsecnt:   integer;
  end;


type
  TDialogue = record
    filename:    string;
    author:      string;
    description: string;
    lastupdated: TDateTime;
    nodes:       array of TDialogueNode;
    nodecount:   integer;

  end;


implementation

end.
