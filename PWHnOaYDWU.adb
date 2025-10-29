with Ada.Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Print is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Worker_Task is
      entry Start(Id : in Integer);
   end Worker_Task;
   
   -- 实现任务类型
   task body Worker_Task is
      My_Id : Integer;
   begin
      accept Start(Id : in Integer) do
         My_Id := Id;
      end Start;
      
      for I in 1..3 loop
         TIO.Put_Line("Task " & Integer'Image(My_Id) & " - Message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以显示并行效果
      end loop;
   end Worker_Task;
   
   -- 声明任务数组
   subtype Task_Range is Integer range 1..5;
   Tasks : array(Task_Range) of Worker_Task;
   
begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动所有任务
   for Id in Task_Range loop
      Tasks(Id).Start(Id);
   end loop;
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 等待所有任务完成
   TIO.Put_Line("Tasks are running in parallel...");
   
   -- 主任务也打印一些消息
   for I in 1..3 loop
      TIO.Put_Line("Main task - Message " & Integer'Image(I));
      delay 0.15;
   end loop;
   
   TIO.Put_Line("Program completed.");
end Parallel_Print;