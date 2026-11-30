Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054614;
	b=jC3IuRnTCRAJ4U+3ivyZr8Oa5CmL8FibF0QDandpvKiD/khxdkEzmGXzwbE0SSgZuEi4
	 BVNWaq9ohMVPYP4biFpi1BpBFv4ic5CbptdqFlGEPHSE0VYcYZJziH2pQ59uf86KlWY0N
	 NccPexRz38qGXXWwwObCnPwtZz8H4yQSz3rXHl0m3E8qREO4wtZ5aQZj7Mfu8mPQSvXZ6
	 KO0g6dJr0SNq+bnX89QC/4wRtNcnDTwkLslrmfSNyr/zekJfL4ltbg98lLIM/cKOJD/dA
	 5LEDjbvQSKT0CYyiP9IDmGtcnOV7BuIAsOqIyZpWnLhcLB7ekQVWVAd6sJA5jjDli6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054614;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KdtztiBSwQ+aoOsUrJlrTS8E9vfCcjPkoX336zOvbbw=;
	b=C2N3nMlx+FaWmAtJLdbUc8OIlcCqI9GGqDCRLkbjZFGDxG5tOD1f1XOFgRtI06ElFOPZ
	 QUD8QSt9lY32UiMJj3KTBJ686w4k6W9IQko/9VKlp/upuFTOsHFpAljfJs1fh0dHrwg6F
	 BrAF281C+gYQNV1QcM3lW6J0GdwbVLJ9iN0OQVm1UpVslY8grvBKWlOwW+Jw2zEYQH9jD
	 HgrplgL2+t29TCDR3/Gp9tjNvEBY79Bw6DKhNgo5FkSZGhEdk41NAZIUoDveo+ITHNXSm
	 SIWEGuepYpZx7vrgr/79+H5HQsMEKYg0mwzuuCGCvYDdseRCgtVatR/bnZ0YmdU7yyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q58Dlm88;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1139606A320;
	Mon, 30 Nov 2026 16:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1139606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Q58Dlm88
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5BDED1477;
	Mon, 30 Nov 2026 08:03:28 -0800 (PST)
Received: from [10.57.35.136] (unknown [10.57.35.136])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 706953F7D8;
	Mon, 30 Nov 2026 08:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054611; bh=TmHh7Bfmto12tH8BKm3w2fZkWlirrOnnyL4zcj7KUxo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Q58Dlm88KgKPJ3/oDnOg5COJ9XODxMAC6XoEkbA9X8YTQ7L/QWGqQsthJDUbO4LOk
	 ajXv9CMHhAAGzk+F1/lNzzpy94LW6Lnr4hByMq4272c/7mKq1+Vh5sgYc3wZWhQLuq
	 f9h/yWFe56drUWrse+9YPPcc0VcSpL+ZJt7L2tVE=
Message-ID: <8b654253-c79d-46cf-9f80-220d36ec3226@arm.com>
Date: Mon, 30 Nov 2026 16:03:22 +0000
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
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <4019452b-b25f-4c17-bc5c-570a28782bf1@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Sizhe,

On 11/09/2026 07:41, Sizhe Liu wrote:
> On 2026/9/9 5:02, Arnaldo Carvalho de Melo wrote:
>> On Tue, Sep 08, 2026 at 10:05:01PM +0800, Sizhe Liu wrote:
>>> The original hisi-ptt-decoder only prints raw hex values with
>>> generic field names for DW0/DW1/DW2/DW3, without classifying TLP
>>> types or decoding DW0/DW1/DW2/DW3 fields according to the hardware-
>>> defined packet format.
>>>
>>> This series enhances the HiSilicon PTT (PCIe Trace and Tuning) packet
>>> decoder in perf tool to provide detailed field-level parsing of TLP
>>> headers based on message type, and adds a versioning mechanism for
>>> backward compatibility both in hisi_ptt driver and perf tool.
>>
>> Series is sashiko clean by now, has a Reviewed-by, but it touches both
>> kernel and tools, I wouldn't have a problem if it was processed by 
>> whoever
>> maintains the kernel part.
>>
>> - Arnaldo
>>
> 
> Hi Suzuki,
> 
> The series is now Sashiko-clean and has Reviewed-by tags. It touches both
> driver and tools. Arnaldo is fine with the tools part. Would you mind
> reviewing the driver part and picking it up through your tree if it 
> looks good?
> 
> If there are any changes needed, please let me know.
> 
> Link: https://lore.kernel.org/all/20260908140509.2485649-1- 
> liusizhe5@huawei.com/

I ran AI review and it came up with the following. Now, I am not an
expert on the topic, so take it with a pinch of salt. Please could
you take a look ?

For patch "perf hisi-ptt: Add field-level parsing for header 
DW0/DW1/DW2/DW3"


Under the documented TLP layout, MRd requests with TH=1 carry a steering 
tag in DW1’s low byte. Both new printers interpret this as byte enables. 
A synthetic request with DW1=0x123456a5 produces:

      Tag<7:0> 56 Last DW BE a First DW BE 5

      It should report ST<7:0> a5. I reproduced this with both trace 
formats. Related cases include MWr with TPH, where the tag field carries 
ST, and AtomicOp requests, whose byte-enable fields are reserved when TH 
is clear. The decoder needs to retain TH
      and select the appropriate interpretation. See PCIe 6.0, §2.2.7.1 
(https://courses.cs.washington.edu/courses/cse470/26sp/readings/PCI%20Express%20Base%20Specification%20Revision%206.0.pdf)



Here is a test that it generated :

$ cat decoder-test.py

# SPDX-License-Identifier: GPL-2.0
import pathlib
import random
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent

def decode(binary, words, pattern, header):
     args = [str(root / binary), str(words), str(pattern)]
     args += [hex(n) for n in header]
     return subprocess.check_output(args, text=True)

rng = random.Random(12345)
for words in (4, 8):
     for _ in range(32):
         header = [rng.getrandbits(32) for _ in range(4)]
         before = decode("decoder-baseline", words, 0, header)
         after = decode("decoder-current", words, 0, header)
         assert before == after, (words, header, before, after)
print("PASS: legacy output matches origin/next for 64 pairs of packets")

# PCIe memory read with a TPH Steering Tag (TH=1), not byte enables.
for words in (4, 8):
     head0 = (1 << 22) if words == 4 else (1 << 16)
     output = decode("decoder-current", words, 1, [head0, 0x123456a5, 
0x1000, 0])
     (root / ("tph-" + str(words) + "dw.txt")).write_text(output)
     print("TPH example:", words, "DW:", output.splitlines()[1 if words 
== 4 else 2].strip())

# AtomicOp FetchAdd: byte enables are reserved when TH=0.
for words in (4, 8):
     head0 = (2 << (30 if words == 4 else 29)) | (0xc << (25 if words == 
4 else 24))
     output = decode("decoder-current", words, 1, [head0, 0x12345600, 
0x1000, 0])
     (root / ("atomic-" + str(words) + "dw.txt")).write_text(output)
print("Saved TPH/AtomicOp reproducer output.")

if "--fixed" in sys.argv:
     count = 0
     for words in (4, 8):
         for fmt in range(4):
             for typ in range(32):
                 h0 = (fmt << (30 if words == 4 else 29)) | (typ << (25 
if words == 4 else 24))
                 header = [h0, 0x123456a5, 0x1000, 0]
                 old = decode("decoder-current", words, 0, header)
                 new = decode("decoder-fixed", words, 0, header)
                 assert old == new
                 if typ not in (0xc, 0xd, 0xe) or fmt < 2:
                     assert decode("decoder-current", words, 1, header) 
== decode("decoder-fixed", words, 1, header)
                 count += 1
     for words in (4, 8):
         for fmt, typ in ((0, 0), (1, 0), (2, 0), (3, 0), (2, 0x1b), (3, 
0x1b), (2, 0xc), (3, 0xc), (2, 0xd), (3, 0xd), (2, 0xe), (3, 0xe)):
             for th in (0, 1):
                 h0 = (fmt << (30 if words == 4 else 29)) | (typ << (25 
if words == 4 else 24)) | (th << (22 if words == 4 else 16))
                 out = decode("decoder-fixed", words, 1, [h0, 
0x123456a5, 0x1000, 0])
                 line = out.splitlines()[1 if words == 4 else 2]
                 if th and typ == 0 and fmt >= 2:
                     assert "ST<7:0> 56" in line and "Tag<7:0>" not in line
                     assert "Last DW BE a First DW BE 5" in line
                 elif th:
                     assert "ST<7:0> a5" in line and "DW BE" not in line
                 elif typ in (0xc, 0xd, 0xe):
                     assert "Reserved a5" in line and "DW BE" not in line
                 else:
                     assert "Last DW BE a First DW BE 5" in line
     print("PASS: candidate fix, 48 TH/type/width cases and", count, 
"compatibility cases")




> 
> Thanks for your time!
> Sizhe
> 
>>> --- Changes in v4: - Add missing space in hisi-ptt.rst (Sashiko). -
>>> Widen the pattern bit field in struct hisi_ptt_trace_ctrl (Sashiko). 
>>> - Add protocol defined TLP header length parsing in patch 05/08. -
>>> Add MRd and DMRr message types parsing in patch 05/08. - Add comment
>>> for enum hisi_ptt_pkt_msg_type in patch 05/08. - Add DW0 and DW1
>>> fields analysing in patch 06/08. - Refine bit-fields parsing of DW0/
>>> DW1/DW2/DW3 based on different requests in patch 06/08. - Refine the
>>> description of pattern=1 in the document in patch 07/08. - Extract
>>> the bit-field printing of v1 version into functions in patch 08/08. -
>>> Link to v3: https://lore.kernel.org/linux-
>>> pci/20260903075241.1445338-1-liusizhe5@huawei.com/
>>>
>>> Changes in v3: - Add explicit inclusion of <stdbool.h> (Sashiko). -
>>> Make patch 07/08 apply cleanly to mainline (Yushan). - Pick up the
>>> reviewed-by tag (Yushan). - Link to v2: https://lore.kernel.org/
>>> linux-pci/20260827140442.2031128-1-liusizhe5@huawei.com/
>>>
>>> Changes in v2: - Split patch 01/10 and patch 02/10 from series v1
>>> into independent patch series for backporting (Bjorn). - Use bitwise
>>> operations instead of C bitfields for cross-platform cases (Sashiko).
>>> - Add `pattern` parameter in hisi_ptt driver for layout
>>> compatibility. - Link to v1: https://lore.kernel.org/linux-
>>> pci/20260604075005.2219785-1-liusizhe5@huawei.com/
>>>
>>> --- Sizhe Liu (8): perf hisi-ptt: Abstract trace data buf and offset 
>>> perf hisi-ptt: Complete the field names for 4DW and 8DW packets perf
>>> hisi-ptt: Extract the raw data printing part perf hisi-ptt: Merge
>>> 4DW and 8DW HEAD0 printing perf hisi-ptt: Add parsing of supported
>>> message types and proto length perf hisi-ptt: Add field-level
>>> parsing for header DW0/DW1/DW2/DW3 hwtracing: hisi_ptt: Add pattern
>>> PMU config for trace format selection perf hisi-ptt: Pass pattern
>>> version to decoder for compatibility
>>>
>>> Documentation/trace/hisi-ptt.rst              |  26 +- drivers/
>>> hwtracing/ptt/hisi_ptt.c              |  25 +- drivers/hwtracing/ptt/
>>> hisi_ptt.h              |   4 + tools/perf/arch/arm64/util/hisi-
>>> ptt.c         |  18 + .../hisi-ptt-decoder/hisi-ptt-pkt-decoder.c
>>> | 593 ++++++++++++++++-- .../hisi-ptt-decoder/hisi-ptt-pkt-
>>> decoder.h   | 241 ++++++- tools/perf/util/hisi-
>>> ptt.c                    |  51 +- tools/perf/util/hisi-
>>> ptt.h                    |   9 +- 8 files changed, 872
>>> insertions(+), 95 deletions(-)
>>>
>>> -- 2.33.0
> 

