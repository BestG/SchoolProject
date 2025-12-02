using System;

namespace Guy_Project
{
    public class Worker : Person
    {
        public int WorkerID { get; set; }
        public string Job { get; set; }
        public TimeSpan WorkTime { get; set; }
        public decimal Income { get; set; }
        public DateTime BirthDate { get; set; }
        public DateTime WorkStartDate { get; set; }
    }
}