using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        // GET: api/sample
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return new string[] { "value1", "value2" };
        }

        // GET: api/sample/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            return "value";
        }

        // POST: api/sample
        [HttpPost]
        public void Post([FromBody] string value)
        {
            // Add implementation here
        }

        // PUT: api/sample/5
        [HttpPut("{id}")]
        public void Put(int id, [FromBody] string value)
        {
            // Add implementation here
        }

        // DELETE: api/sample/5
        [HttpDelete("{id}")]
        public void Delete(int id)
        {
            // Add implementation here
        }
    }
}