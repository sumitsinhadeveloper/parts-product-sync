public with sharing class PartToProductScheduler implements Schedulable {
    public void execute(SchedulableContext ctx) {
        // Validate caller allowed to run. Throws if not allowed.
        PartToProductGuard.validateCurrentUserCanRun();

        // Execute batch — choose an appropriate batch size depending on org data volumes
        Database.executeBatch(new PartToProductBatch(), 200);
    }

    // Helper to schedule programmatically
    public static String scheduleJob(String jobName, String cronExpression) {
        PartToProductScheduler sched = new PartToProductScheduler();
        return System.schedule(jobName, cronExpression, sched);
    }
}