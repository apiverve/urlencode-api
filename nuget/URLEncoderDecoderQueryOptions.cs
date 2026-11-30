using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.URLEncoderDecoder
{
    /// <summary>
    /// Query options for the URL Encoder/Decoder API
    /// </summary>
    public class URLEncoderDecoderQueryOptions
    {
        /// <summary>
        /// The text to encode; leading and trailing whitespace is encoded too
        /// </summary>
        [JsonProperty("text")]
        public string Text { get; set; }

        /// <summary>
        /// The action to perform
        /// </summary>
        [JsonProperty("action")]
        public string Action { get; set; }

        /// <summary>
        /// component (default) percent-encodes spaces as %20 and leaves + alone; form follows application/x-www-form-urlencoded, encoding spaces as + and decoding + as a space
        /// </summary>
        [JsonProperty("mode")]
        public string Mode { get; set; }
    }
}
