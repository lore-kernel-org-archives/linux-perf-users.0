Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414659;
	b=qoWQ4azhKPCwNLxc0KJZPO6bzgDmIGUgvbx04WIE76i8797GkAZ5u7YP46KHb4BjzuqN
	 uCLn64gQ/0gjUGDFGRoKcb0cbLnZ0joh69iBRP4wx6LcmGBVqGoKHhY/wh1De/Xpcdq0w
	 Xd8ANCZcXKIXI54IT5yjzKVYClennl366+6gpeUNGY9NXWYMleRyOgX8llxW6BxZoW7Nv
	 GvwEdnUzQtnojB87dHSPrzexDMBFVCKbr2+KCy7aVscIJ0LYgwR4Ph05N20PYZEBZvCNV
	 MhkaUMsGzsSPqevPu5mlQVjyzKddJ1hQ/BZLQAYu3mspNWhCz0bMiV7YifCCOjkWkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HkYZavQigCR6Vy0itWEZIWaIDVMyC4/Oj2/QZxB2enE=;
	b=eJLIdP1pRcpD571sfg15ycZ6/dSvfNQXPAO4aW7qevvVfOIV196aFagnBx+MNggVmycn
	 RYizIi2udF7KnN24r1MgxyGfLvMeOwH/SqFiFEpsUmbxW5enQubPjQyaUiLUaMYt7Xxoq
	 4NFyqnRbIbzartsxj4NreMdBsRNfti/N0SL+beQxdAo1TQe8HwsRZyondhNgbZLuIGUNF
	 KJD8H1Hg5qJcpNOP2+IM/VWg3tKfGukNb9tWn/Du4hysaP4gRjczlBB8lPqnC7ow0jG6e
	 jhKdkI/qpUF+ODkSwXJN6DPfZyAvghBjL0Mz4Fp9YtYwu4G6L4h0mBDuEAqVCPf3XIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RZEM6KxO;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AC3606A321
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RZEM6KxO
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso15510185e9.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797414656; x=1798019456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HkYZavQigCR6Vy0itWEZIWaIDVMyC4/Oj2/QZxB2enE=;
        b=RZEM6KxOyF80T4u7kU6d0casnS1F2Ud/aJnO7fKaj018pxcAuRo1rHfDkJbuksAz0T
         KdjJ5vwxsh0SP9DJMgoyggsVY4QBBIDd2NAPz3l3Juf4W9ouogaSsNSVdUUQDsuDPlYg
         m/sZGydjlApvDPWQft+SDzGjQsfuyNSFIcS7y8qMx/GBKJ7PM57Msn6rFABICPohrPfx
         3shK0M4a1BYfq7PnxTsXrynne/R/2P7sC0YA3ujNYddeJSqepmqxHHrPAdXQGA8Cmpbt
         kf1QG6LSbfwsLdLQ+IF3w/YbuTU856HK8Sl+XiKbPwlDgxORl1lnNuB1vvlJ01FRh7Iz
         F4SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414656; x=1798019456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkYZavQigCR6Vy0itWEZIWaIDVMyC4/Oj2/QZxB2enE=;
        b=tK/SgOS6lAhdIosQnGK0Z22CMfTuaTptEE0I9jXCXuJRNCmqVJK1seaIkjuuZxmYrS
         o0DvtH8ghKkkq/yga0OeykuYYkaBjWpkvSrKo/x+ajpuUA42Yxt6E+TCZZoMkR/e4j+8
         tPiHk30usZH8oyGaoXdQATVqySZxXQs+zGJmQVpo3XHwV8fbyZzUFPm3wj1+e0Mh5pKw
         IQsqPgyhLeQxvMxs0TcgV42Lp9kMFwpy//alfykMMfnS1jXQasHCbGR1q0dbitGjw/+x
         Iid97wXMz893/2C8ZgSIq9DREK9S/qIwobJynMVQu9sUDhbi6pFUcIAAKK0Wmqs36Tzv
         UKPw==
X-Forwarded-Encrypted: i=1; AL+hErHnWw6L3fwdPVklQ2NbM4FMljduxejb9Dv/vtkdXrn5WnpijkZwEpydgF+g822TPJQjIUa1UuHBO3X+3f3V6YLw@vger.kernel.org
X-Gm-Message-State: AB4q+uHa8BeVe6mTN+Q8RCHIOyyNi2O0zDt0ePl2OWj1Ee67pOKv8B46
	MXiTf6kn+SkucY2JizjvOkSQZL1iZOKyWkltIrmwSqF4cZknYdShxWTt+YsHN88VKNs=
X-Gm-Gg: AZFdTZcbR+hp9V7vY9kpS1WG2cw8X5m0O0T7NLHEBWmM7XxY724FduwdGzKbWKaSiep
	u1xW2a7rQInpjYrx7YZKU5Q5B7cxOJvaBOBzCvKpWvy8qVj9mFNc8qAaOJba9s+gx//fVXgqL3t
	oYxOLPf1e+X61vCnmr/ZlVWXGPhK6OsfjkmJBdE47QYT6Qc/ZSsuFSx+mOluax0lKfnVZfyLt+y
	LtDTFDKHVZQd+BYUSExMEvXq3rdUhc2yqr7rPlIK1cZLscDT14jpGwctV4RUGXU8ZtWiOnE6Q0L
	oZuO1EFylkenmCpYJCNiJ9vK24lcBG8G71mykFGA7OQoXlf6kP/s0kae5ACbQBbQhB3O45WkMLP
	7QRiYWKFLP37hLMjSvg4+NrrNNPJf5flLsVbbjTATsAZqTcEyPK+yTVPrQV3S+PPCh1xiEYL+/T
	4zf/sU5GfRczMG4Q45oSZT8GwwEkL7Nd9GPkHlfOpP/BVJ+gOWZuItdGQkogwnCZU81KGKiIHbo
	wWPIb/uDLfJO5nsMQurXKuicpYCctbeqBsOOxFt8gkPF0VjDit7JR2XaxhklElINabT1t76HGs4
	wg3QbETyjEX/lN3kpk+BRJRN0AZamfnuWZambCg+o4aisM//CvKHXvw=
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr26649335e9.1.1797414656394;
        Wed, 16 Dec 2026 01:50:56 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348a0basm32628225e9.2.2026.12.16.01.50.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:50:55 -0800 (PST)
Message-ID: <3857a0bc-99c2-45d6-a602-e7bc6f6d1463@linaro.org>
Date: Wed, 16 Dec 2026 09:50:54 +0000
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
Subject: Re: [PATCH v3 01/36] perf jit: Add address ranges to DWARF
 compilation units
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>,
 Suyash Mahar <smahar@meta.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-1-ded477841da5@linaro.org>
 <ayGV13i1gGFB_9po@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <ayGV13i1gGFB_9po@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 19:32, Namhyung Kim wrote:
> Hi James,
> 
> On Mon, Dec 14, 2026 at 03:01:06PM +0000, James Clark wrote:
>> The JIT ELF writer emits a line table and a compilation unit containing
>> only DW_AT_stmt_list. LLVM locates the CU by address before looking up a
>> source line, but the CU address range isn't written into the DWARF.
>> Therefore it can't resolve these files even though GNU addr2line could
>> by reading the line table directly. This means that JIT src line lookups
>> when LLVM is used.
> 
> You mean it fails when LLVM is used, right?
> 

Yes it should say that, will fix.

>>
>> Pass the generated code size to the debug information writer and emit
>> DW_AT_low_pc and DW_AT_high_pc address ranges. Also mark the compilation
>> unit as childless to match its contents.
>>
>> Add a test which writes JIT debug information at a nonzero runtime load
>> address and resolves an ELF-relative address through LLVM.
>>
>> Fixes: c3f8644c21df ("perf report: Support LLVM for addr2line()")
>> Signed-off-by: James Clark <james.clark@linaro.org>
>> ---
>>   tools/perf/tests/genelf.c      | 70 +++++++++++++++++++++++++++++++++++++++++-
>>   tools/perf/util/genelf.c       |  2 +-
>>   tools/perf/util/genelf.h       |  3 +-
>>   tools/perf/util/genelf_debug.c | 22 +++++++++----
>>   4 files changed, 88 insertions(+), 9 deletions(-)
>>
>> diff --git a/tools/perf/tests/genelf.c b/tools/perf/tests/genelf.c
>> index 95f3be1b683a..4d23778c1979 100644
>> --- a/tools/perf/tests/genelf.c
>> +++ b/tools/perf/tests/genelf.c
>> @@ -5,6 +5,8 @@
>>   #include <string.h>
>>   #include <unistd.h>
>>   #include <linux/compiler.h>
>> +#include <linux/kernel.h>
>> +#include <linux/unaligned.h>
>>   
>>   #include "debug.h"
>>   #include "tests.h"
>> @@ -12,6 +14,8 @@
>>   #ifdef HAVE_JITDUMP
>>   #include <libelf.h>
>>   #include "../util/genelf.h"
>> +#include "../util/jitdump.h"
>> +#include "../util/llvm.h"
>>   #endif
>>   
>>   #define TEMPL "/tmp/perf-test-XXXXXX"
>> @@ -50,4 +54,68 @@ static int test__jit_write_elf(struct test_suite *test __maybe_unused,
>>   #endif
>>   }
>>   
>> -DEFINE_SUITE("Test jit_write_elf", jit_write_elf);
>> +static int test__jit_write_elf_dwarf(struct test_suite *test __maybe_unused,
>> +				     int subtest __maybe_unused)
>> +{
>> +#if defined(HAVE_JITDUMP) && defined(HAVE_LIBDW_SUPPORT) && defined(HAVE_LIBLLVM_SUPPORT)
>> +	const uint64_t load_addr = 0x12340000;
>> +	static const char filename[] = "jit.c";
>> +	unsigned char code[16] = { 0 };
>> +	unsigned char debug[2 * (sizeof(struct debug_entry) + sizeof(filename))];
>> +	struct debug_entry *entry = (struct debug_entry *)debug;
>> +	char path[] = TEMPL;
>> +	char *file = NULL;
>> +	unsigned int line = 0;
>> +	int fd, ret = TEST_FAIL;
>> +
>> +	/* The second row terminates the first row's source-line range. */
>> +	for (int i = 0; i < 2; i++) {
>> +		put_unaligned(load_addr + i * 8, &entry->addr);
>> +		put_unaligned(42 + i, &entry->lineno);
>> +		put_unaligned(0, &entry->discrim);
>> +		memcpy(entry + 1, filename, sizeof(filename));
>> +		entry = debug_entry_next(entry);
>> +	}
>> +
>> +	fd = mkstemp(path);
>> +	if (fd < 0) {
>> +		perror("mkstemp failed");
>> +		return TEST_FAIL;
>> +	}
>> +
>> +	if (jit_write_elf(fd, load_addr, "main", code, sizeof(code),
>> +			  debug, 2, NULL, 0, 0))
>> +		goto out;
>> +
>> +	/* LLVM must find the CU from the ELF address before reading its lines. */
>> +	if (llvm__addr2line(path, GEN_ELF_TEXT_OFFSET + 4, &file, &line,
>> +			    NULL, false, NULL, NULL) <= 0) {
>> +		pr_debug("LLVM could not resolve the JIT source line\n");
>> +		goto out;
>> +	}
>> +	if (!file || strcmp(file, filename) || line != 42) {
>> +		pr_debug("Unexpected JIT source line: %s:%u\n", file ?: "??", line);
>> +		goto out;
>> +	}
>> +	ret = TEST_OK;
>> +out:
>> +	free(file);
>> +	close(fd);
>> +	unlink(path);
>> +	return ret;
>> +#else
>> +	return TEST_SKIP;
>> +#endif
>> +}
>> +
>> +static struct test_case tests__jit_write_elf[] = {
>> +	TEST_CASE("Write JIT ELF", jit_write_elf),
>> +	TEST_CASE_REASON("Resolve JIT ELF source line with LLVM", jit_write_elf_dwarf,
>> +			 "requires JIT dump, libdw and LLVM support"),
>> +	{ .name = NULL, }
>> +};
>> +
>> +struct test_suite suite__jit_write_elf = {
>> +	.desc = "Test jit_write_elf",
>> +	.test_cases = tests__jit_write_elf,
>> +};
>> diff --git a/tools/perf/util/genelf.c b/tools/perf/util/genelf.c
>> index 14882def9704..fc145f9401d2 100644
>> --- a/tools/perf/util/genelf.c
>> +++ b/tools/perf/util/genelf.c
>> @@ -449,7 +449,7 @@ jit_write_elf(int fd, uint64_t load_addr __maybe_unused, const char *sym,
>>   
>>   #ifdef HAVE_LIBDW_SUPPORT
>>   	if (debug && nr_debug_entries) {
>> -		retval = jit_add_debug_info(e, load_addr, debug, nr_debug_entries);
>> +		retval = jit_add_debug_info(e, load_addr, csize, debug, nr_debug_entries);
>>   		if (retval)
>>   			goto error;
>>   	} else
>> diff --git a/tools/perf/util/genelf.h b/tools/perf/util/genelf.h
>> index 9f0b875d6548..67309794239a 100644
>> --- a/tools/perf/util/genelf.h
>> +++ b/tools/perf/util/genelf.h
>> @@ -10,7 +10,8 @@ int jit_write_elf(int fd, uint64_t code_addr, const char *sym,
>>   		  void *unwinding, uint64_t unwinding_header_size, uint64_t unwinding_size);
>>   #ifdef HAVE_LIBDW_SUPPORT
>>   /* genelf_debug.c */
>> -int jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries);
>> +int jit_add_debug_info(Elf *e, uint64_t code_addr, int code_size,
>> +		       void *debug, int nr_debug_entries);
>>   #endif
>>   
>>   #if   defined(__arm__)
>> diff --git a/tools/perf/util/genelf_debug.c b/tools/perf/util/genelf_debug.c
>> index 7d9ef43aa6ac..a124ab40f36b 100644
>> --- a/tools/perf/util/genelf_debug.c
>> +++ b/tools/perf/util/genelf_debug.c
>> @@ -449,9 +449,13 @@ add_debug_abbrev(struct buffer_ext *be)
>>   {
>>           emit_unsigned_LEB128(be, 1);
>>           emit_unsigned_LEB128(be, DW_TAG_compile_unit);
>> -        emit_unsigned_LEB128(be, DW_CHILDREN_yes);
>> +	emit_unsigned_LEB128(be, DW_CHILDREN_no);
>>           emit_unsigned_LEB128(be, DW_AT_stmt_list);
>>           emit_unsigned_LEB128(be, DW_FORM_data4);
>> +	emit_unsigned_LEB128(be, DW_AT_low_pc);
>> +	emit_unsigned_LEB128(be, DW_FORM_addr);
>> +	emit_unsigned_LEB128(be, DW_AT_high_pc);
>> +	emit_unsigned_LEB128(be, DW_FORM_addr);
> 
> Broken whitespaces.
> 
> Thanks,
> Namhyung
> 
> 

Oops, this function has spaces for some reason. Will use spaces so it's 
consistent.

>>           emit_unsigned_LEB128(be, 0);
>>           emit_unsigned_LEB128(be, 0);
>>           emit_unsigned_LEB128(be, 0);
>> @@ -459,9 +463,11 @@ add_debug_abbrev(struct buffer_ext *be)
>>   
>>   static void
>>   add_compilation_unit(struct buffer_ext *be,
>> -		     size_t offset_debug_line)
>> +		     size_t offset_debug_line, int code_size)
>>   {
>>   	struct compilation_unit_header *comp_unit_header;
>> +	uintptr_t low_pc = GEN_ELF_TEXT_OFFSET;
>> +	uintptr_t high_pc = low_pc + code_size;
>>   	size_t old_size = buffer_ext_size(be);
>>   
>>   	buffer_ext_add(be, &default_comp_unit_header,
>> @@ -469,6 +475,9 @@ add_compilation_unit(struct buffer_ext *be,
>>   
>>   	emit_unsigned_LEB128(be, 1);
>>   	emit_uword(be, offset_debug_line);
>> +	/* DW_FORM_addr uses the address size declared in the CU header. */
>> +	buffer_ext_add(be, &low_pc, sizeof(low_pc));
>> +	buffer_ext_add(be, &high_pc, sizeof(high_pc));
>>   
>>   	comp_unit_header = buffer_ext_addr(be) + old_size;
>>   	comp_unit_header->total_length = (buffer_ext_size(be) - old_size) -
>> @@ -476,7 +485,7 @@ add_compilation_unit(struct buffer_ext *be,
>>   }
>>   
>>   static int
>> -jit_process_debug_info(uint64_t code_addr,
>> +jit_process_debug_info(uint64_t code_addr, int code_size,
>>   		       void *debug, int nr_debug_entries,
>>   		       struct buffer_ext *dl,
>>   		       struct buffer_ext *da,
>> @@ -489,7 +498,7 @@ jit_process_debug_info(uint64_t code_addr,
>>   		put_unaligned(get_unaligned(&ent->addr) - code_addr, &ent->addr);
>>   		ent = debug_entry_next(ent);
>>   	}
>> -	add_compilation_unit(di, buffer_ext_size(dl));
>> +	add_compilation_unit(di, buffer_ext_size(dl), code_size);
>>   	add_debug_line(dl, debug, nr_debug_entries, GEN_ELF_TEXT_OFFSET);
>>   	add_debug_abbrev(da);
>>   	if (0) buffer_ext_dump(da, "abbrev");
>> @@ -498,7 +507,8 @@ jit_process_debug_info(uint64_t code_addr,
>>   }
>>   
>>   int
>> -jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries)
>> +jit_add_debug_info(Elf *e, uint64_t code_addr, int code_size,
>> +		   void *debug, int nr_debug_entries)
>>   {
>>   	Elf_Data *d;
>>   	Elf_Scn *scn;
>> @@ -510,7 +520,7 @@ jit_add_debug_info(Elf *e, uint64_t code_addr, void *debug, int nr_debug_entries
>>   	buffer_ext_init(&di);
>>   	buffer_ext_init(&da);
>>   
>> -	if (jit_process_debug_info(code_addr, debug, nr_debug_entries, &dl, &da, &di))
>> +	if (jit_process_debug_info(code_addr, code_size, debug, nr_debug_entries, &dl, &da, &di))
>>   		goto out;
>>   
>>   	/*
>>
>> -- 
>> 2.43.0
>>

