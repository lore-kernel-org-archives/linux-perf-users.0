Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756962;
	b=a1T/8ePgEppaEft/SHiACViNGZ56xGwV2etNZ0oFKNqWH4iD4i4WsdHT6d5JHs39c70l
	 bnz7LtCXpFrWrF+uem4P5oqiWAPkqGv4KPohMqU0lPH7OLAhxKlQjXSDuXMsXz5ISU1Vu
	 rT4F3nFuzvyqsYriiqm7uon83AJD2oohTAo7rK/DpkNcYDZaqC3vXvx/G88NSN8/BQxR+
	 lMkbO4+ujnWStnjl0fcPekTo1PuzkzEh6sPuvHKjq7liGffyjVRnrKYtnEMV8FtnVDgI3
	 yT+O5pNRGW6I8HSxIQo9GrJcU/rXVa8wKDnLKYDlJoRoCi9ToMyY1PJRgIoQ5XKz8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756962;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NjQgXjcfbR+DTIiGzUMHMsZXey/9LuTJGu/VRk8fsew=;
	b=Gp012Y81lRG8IzLhzphXdjJXouOe5VhDvTQB2PXch4uHz7N9bjxkv9MGl5OckfWeV+Oz
	 dgFoewdSNHYYBsHirS/tBXZwyI9r2nPaJoXk00fZfsMH3451oPfz9TVeNkj5zlXpB9eeR
	 xXfq1ZvWQPU5Ohd6hBqTdImrUj9Ip+nX7Kj5YdaBastIKAr8kRCKkSlIUe2kvgnBHxs04
	 83/OqFHtO/8C33s7UqqcBAQk7KFK5D9ApPpDLW/Rze0uwC6ZASQ0ujKGGHLhzfaHnkeQ/
	 XN+A3tbnGaDUa7l2AuTWCaPzBubfsZpxvPLPwqx4vC3JEekv3EBSB9L8+0YvTGTCbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sBv7miZ6;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17653606A32D;
	Tue,  8 Dec 2026 19:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17653606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=sBv7miZ6
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 318901476;
	Tue,  8 Dec 2026 11:09:18 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BE9793F632;
	Tue,  8 Dec 2026 11:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796756960; bh=vOfXkKguFje977BezRKoxCPzgWERfsXMGV+lRAnZ/0M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=sBv7miZ6n7RHZKSneI3GyjUOKQREVLmkkL5wvaQV6VF89qPbYSq36TYuNiJ0AymRe
	 kiDbhxtYkulVWFzzT9o0jowq3DGKrZw6hIX2KineDODx7WZSmHhmBRCd4i0/uaC1Ug
	 xwX+J+LGFzK+JdTRhZYqOSBj/jg+a6T4zK2v9xWU=
Message-ID: <43490f77-8168-4675-9f5e-a7f9d7d56075@arm.com>
Date: Tue, 8 Dec 2026 19:09:14 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/8] Enhance TLP packet decoder with field-level
 parsing and versioning
Content-Language: en-GB
To: Sizhe Liu <liusizhe5@huawei.com>
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
 corbet@lwn.net, skhan@linuxfoundation.org, bhelgaas@google.com,
 yangyccccc@gmail.com, jic23@kernel.org, john.g.garry@oracle.com,
 will@kernel.org, james.clark@linaro.org, mike.leach@arm.com,
 leo.yan@linux.dev, peterz@infradead.org, mingo@redhat.com,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, wangyushan12@huawei.com, wuzongyu1@huawei.com,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-doc@vger.kernel.org, linuxarm@huawei.com, prime.zeng@hisilicon.com,
 Arnaldo Carvalho de Melo <acme@kernel.org>
References: <20260908140509.2485649-1-liusizhe5@huawei.com>
 <aqB37YCMUYKodo3N@x2> <4019452b-b25f-4c17-bc5c-570a28782bf1@huawei.com>
 <8b654253-c79d-46cf-9f80-220d36ec3226@arm.com>
 <ca0fb25c-4942-4bda-99af-a052b83ea667@huawei.com>
 <9103ff7f-41f9-463b-a235-64f8721ebf26@arm.com>
 <0124dd3e-5c6f-4ab7-ada8-7a0ddc3e001d@huawei.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <0124dd3e-5c6f-4ab7-ada8-7a0ddc3e001d@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 08/12/2026 13:58, Sizhe Liu wrote:
> 
> On 2026/12/8 21:09, Suzuki K Poulose wrote:
>> On 05/12/2026 07:36, Sizhe Liu wrote:
>>> On 2026/12/1 0:03, Suzuki K Poulose wrote:
>>>> Hi Sizhe,
>>>>
>>>> On 11/09/2026 07:41, Sizhe Liu wrote:
>>>>> On 2026/9/9 5:02, Arnaldo Carvalho de Melo wrote:
>>>>>> On Tue, Sep 08, 2026 at 10:05:01PM +0800, Sizhe Liu wrote:
>>>>>>> The original hisi-ptt-decoder only prints raw hex values with
>>>>>>> generic field names for DW0/DW1/DW2/DW3, without classifying TLP
>>>>>>> types or decoding DW0/DW1/DW2/DW3 fields according to the hardware-
>>>>>>> defined packet format.
>>>>>>>
>>>>>>> This series enhances the HiSilicon PTT (PCIe Trace and Tuning) 
>>>>>>> packet
>>>>>>> decoder in perf tool to provide detailed field-level parsing of TLP
>>>>>>> headers based on message type, and adds a versioning mechanism for
>>>>>>> backward compatibility both in hisi_ptt driver and perf tool.
>>>>>>
>>>>>> Series is sashiko clean by now, has a Reviewed-by, but it touches 
>>>>>> both
>>>>>> kernel and tools, I wouldn't have a problem if it was processed by 
>>>>>> whoever
>>>>>> maintains the kernel part.
>>>>>>
>>>>>> - Arnaldo
>>>>>>
>>>>>
>>>>> Hi Suzuki,
>>>>>
>>>>> The series is now Sashiko-clean and has Reviewed-by tags. It 
>>>>> touches both
>>>>> driver and tools. Arnaldo is fine with the tools part. Would you mind
>>>>> reviewing the driver part and picking it up through your tree if it 
>>>>> looks good?
>>>>>
>>>>> If there are any changes needed, please let me know.
>>>>>
>>>>> Link: https://lore.kernel.org/all/20260908140509.2485649-1- 
>>>>> liusizhe5@huawei.com/
>>>>
>>>> I ran AI review and it came up with the following. Now, I am not an
>>>> expert on the topic, so take it with a pinch of salt. Please could
>>>> you take a look ?
>>>>
>>>> For patch "perf hisi-ptt: Add field-level parsing for header DW0/ 
>>>> DW1/ DW2/DW3"
>>>>
>>>>
>>>> Under the documented TLP layout, MRd requests with TH=1 carry a 
>>>> steering tag in DW1’s low byte. Both new printers interpret this as 
>>>> byte enables. A synthetic request with DW1=0x123456a5 produces:
>>>>
>>>>       Tag<7:0> 56 Last DW BE a First DW BE 5
>>>>
>>>>       It should report ST<7:0> a5. I reproduced this with both trace 
>>>> formats. Related cases include MWr with TPH, where the tag field 
>>>> carries ST, and AtomicOp requests, whose byte-enable fields are 
>>>> reserved when TH is clear. The decoder needs to retain TH
>>>>       and select the appropriate interpretation. See PCIe 6.0, 
>>>> §2.2.7.1 (https://courses.cs.washington.edu/courses/cse470/26sp/ 
>>>> readings/PCI%20Express%20Base%20Specification%20Revision%206.0.pdf)
>>>>
>>> That's right, in non-flit mode, the mapping of ST[7:0] is different
>>> for Memory Requests. Per PCIe r7.0 sec 2.2.7.1.1 fig 2-43 and fig 2-44,
>>> The Steering Tag (ST[7:0]) reuses the Byte6 (Tag[7:0]) position
>>> in Memory Write Request Header; The ST[7:0] reuses the Byte7
>>> (Last DW BE & First DW BE) position in Memory Read, DMWr, and AtomicOP
>>> Request Headers.
>>>
>>> I think it's ok for this patch series, because there is a more general
>>> representation of Memory Request Headers, per PCIe r7.0 sec 2.2.7.1 
>>> fig 2-36
>>> and fig 2-37.
>>
>>
>> For the record, the agent generated this patch as a fix. Do you think
>> this is reasonable ?
>>
>>
>>
>>
>>
>> diff --git a/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.c 
>> b/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.c
>> index 62b98d98b2e9..f65ae1df1884 100644
>> --- a/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.c
>> +++ b/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.c
>> @@ -169,6 +169,8 @@ static void hisi_ptt_parse_pkt_info(struct 
>> hisi_ptt_pkt_buf *pkt_buf,
>>           FIELD_GET(HISI_PTT_HEAD0_8DW_TYPE, dw);
>>
>>       pkt_buf->pkt_msg_type = hisi_ptt_parse_pkt_msg_type(format, type);
>> +    pkt_buf->th = dw & (pkt_buf->pkt_type == HISI_PTT_4DW_PKT ?
>> +               HISI_PTT_HEAD0_4DW_TH : HISI_PTT_HEAD0_8DW_TH);
>>       pkt_buf->proto_len = hisi_ptt_parse_pkt_header_proto_len(format);
>>   }
>>
>> @@ -269,28 +271,32 @@ static void hisi_ptt_print_head0(struct 
>> hisi_ptt_pkt_buf *pkt_buf)
>>       pkt_buf->pos += HISI_PTT_FIELD_LENGTH;
>>   }
>>
>> -static void hisi_ptt_print_head1_ar64_fields(uint32_t dw)
>> +static void hisi_ptt_print_head1_addr_fields(struct hisi_ptt_pkt_buf 
>> *pkt_buf,
>> +                      uint32_t dw)
>>   {
>> +    enum hisi_ptt_pkt_msg_type type = pkt_buf->pkt_msg_type;
>> +    const char *tag_desc = pkt_buf->th && type == 
>> HISI_PTT_PKT_TYPE_MWR ?
>> +                   "ST<7:0>" : "Tag<7:0>";
>> +
>>       color_fprintf(stdout, PERF_COLOR_BLUE,
>> -              "  %s %x %s %x %s %x %s %x\n",
>> +              "  %s %x %s %x",
>>                 "Requester ID", FIELD_GET(HISI_PTT_HEAD1_AR64_REQ_ID, 
>> dw),
>> -              "Tag<7:0>", FIELD_GET(HISI_PTT_HEAD1_AR64_TAG_7_0, dw),
>> -              "Last DW BE",
>> -              FIELD_GET(HISI_PTT_HEAD1_AR64_LAST_DW_BE, dw),
>> -              "First DW BE",
>> -              FIELD_GET(HISI_PTT_HEAD1_AR64_FIRST_DW_BE, dw));
>> -}
>> +              tag_desc, FIELD_GET(HISI_PTT_HEAD1_AR64_TAG_7_0, dw));
>>
>> -static void hisi_ptt_print_head1_ar32_fields(uint32_t dw)
>> -{
>> -    color_fprintf(stdout, PERF_COLOR_BLUE,
>> -              "  %s %x %s %x %s %x %s %x\n",
>> -              "Requester ID", FIELD_GET(HISI_PTT_HEAD1_AR32_REQ_ID, dw),
>> -              "Tag<7:0>", FIELD_GET(HISI_PTT_HEAD1_AR32_TAG_7_0, dw),
>> -              "Last DW BE",
>> -              FIELD_GET(HISI_PTT_HEAD1_AR32_LAST_DW_BE, dw),
>> -              "First DW BE",
>> -              FIELD_GET(HISI_PTT_HEAD1_AR32_FIRST_DW_BE, dw));
>> +    if (pkt_buf->th && (type == HISI_PTT_PKT_TYPE_MRD ||
>> +               type == HISI_PTT_PKT_TYPE_DMWR ||
>> +               type == HISI_PTT_PKT_TYPE_ATOM)) {
>> +        color_fprintf(stdout, PERF_COLOR_BLUE, " ST<7:0> %x\n",
>> +                  FIELD_GET(HISI_PTT_HEAD1_AR_ST_7_0, dw));
>> +    } else if (type == HISI_PTT_PKT_TYPE_ATOM) {
>> +        color_fprintf(stdout, PERF_COLOR_BLUE, " Reserved %x\n",
> 
> Nit: For consistency with the other print in this function, would it be 
> better to use "%s %x\n" here?
> 
>> +                  FIELD_GET(HISI_PTT_HEAD1_AR_ST_7_0, dw));
>> +    } else {
>> +        color_fprintf(stdout, PERF_COLOR_BLUE,
>> +                  " Last DW BE %x First DW BE %x\n",
> 
> Same nit as above. In general, the patch looks good to me, so
> 
> Reviewed-by: Sizhe Liu <liusizhe5@huawei.com>

Please could you spin this as a proper patch ? Or, even resend the 
series with a similar fix folded ? I don't have the expertise in the
area and don't want to author something that I don't understand ;-)

Cheers
Suzuki


> 
> Regards,
> Sizhe
> 
>> +                  FIELD_GET(HISI_PTT_HEAD1_AR64_LAST_DW_BE, dw),
>> +                  FIELD_GET(HISI_PTT_HEAD1_AR64_FIRST_DW_BE, dw));
>> +    }
>>   }
>>
>>   static void hisi_ptt_print_head1_cfg_fields(uint32_t dw)
>> @@ -333,10 +339,7 @@ static void hisi_ptt_print_head1_fields_v1(struct 
>> hisi_ptt_pkt_buf *pkt_buf,
>>       case HISI_PTT_PKT_TYPE_DMWR:
>>       case HISI_PTT_PKT_TYPE_ATOM:
>>       case HISI_PTT_PKT_TYPE_IO:
>> -        if (pkt_buf->proto_len == HISI_PTT_4DW_HEADER_PROTO_LEN)
>> -            hisi_ptt_print_head1_ar64_fields(dw);
>> -        else
>> -            hisi_ptt_print_head1_ar32_fields(dw);
>> +        hisi_ptt_print_head1_addr_fields(pkt_buf, dw);
>>           break;
>>       case HISI_PTT_PKT_TYPE_CFG:
>>           hisi_ptt_print_head1_cfg_fields(dw);
>> diff --git a/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.h 
>> b/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.h
>> index f17ee6b549ca..5a67975300b8 100644
>> --- a/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.h
>> +++ b/tools/perf/util/hisi-ptt-decoder/hisi-ptt-pkt-decoder.h
>> @@ -76,6 +76,7 @@
>>   #define HISI_PTT_HEAD1_AR64_TAG_7_0        GENMASK_U32(15, 8)
>>   #define HISI_PTT_HEAD1_AR64_LAST_DW_BE        GENMASK_U32(7, 4)
>>   #define HISI_PTT_HEAD1_AR64_FIRST_DW_BE        GENMASK_U32(3, 0)
>> +#define HISI_PTT_HEAD1_AR_ST_7_0            GENMASK_U32(7, 0)
>>   #define HISI_PTT_HEAD2_AR64_RSV2        BIT_U32(31)
>>   #define HISI_PTT_HEAD2_AR64_REQ_SEG        GENMASK_U32(30, 23)
>>   #define HISI_PTT_HEAD2_AR64_RSV1        BIT_U32(22)
>> @@ -239,6 +240,7 @@ struct hisi_ptt_pkt_buf {
>>       size_t len;
>>       enum hisi_ptt_pkt_type pkt_type;
>>       enum hisi_ptt_pkt_msg_type pkt_msg_type;
>> +    bool th;
>>       size_t proto_len;
>>       size_t pattern;
>>   };
>>
>> ---
>>
>>
>> Cheers
>> Suzuki
> 

