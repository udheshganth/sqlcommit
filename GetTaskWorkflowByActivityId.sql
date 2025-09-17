ALTER PROCEDURE GetTaskWorkflowByActivityId
@TaskId bigint ,
@ActivityId bigint,@IsDefault bit )
AS
BEGIN
SET NOCOUNT ON;
DECLARE @strQuery nvarchar(max);
DECLARE @isNonConfirmity BIT;

SET @strQuery = '';
IF @IsDefault = 0)
BEGIN
SELECT ED.*,d.ID as statusId,d.statustype as StatusType,d.Description as StatusDescription
FROM PI_TaskWorkflowExecutionDetails ED
INNER JOIN Pi_TaskWorkflowExecutionDetailsStatus DS ON DS.ID_PI_TaskWorkFlowExecutionDetails = ED.ID
INNER JOIN TM_Status d ON d.ID = DS.ID_TM_status
WHERE ED.ID_TM_TASK = @TaskId AND ED.ID_PI_TaskWorkFlowDetails = @ActivityId;
ELSE
SELECT ED.*,d.ID as statusId,d.statustype as StatusType,d.Description as StatusDescription
FROM PI_TaskWorkflowExecutionDetails ED
INNER JOIN Pi_TaskWorkflowExecutionDetailsStatus DS ON DS.ID_PI_TaskWorkFlowExecutionDetails = ED.ID
INNER JOIN TM_Status d ON d.ID = DS.ID_TM_status
WHERE ED.ID_TM_TASK = @TaskId AND ED.ID_PI_TaskWorkFlowDetails = (SELECT Min(ID_PI_TaskWorkFlowDetails) FROM PI_TaskWorkflowExecutionDetails WHERE ID_TM_TASK = @TaskId);
END
END