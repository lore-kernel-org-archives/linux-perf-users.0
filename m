Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795870053;
	b=AZMLVfbET3K2OoIYlhskdVGuv7ZRnKEegIxIfazBgz7yTrB1qOlkk24QMD7Zqk17doPD
	 Zft51mcdnIhFgjqAIbBYzSu1LgZdvsr1oM2dS6GVIOs31Wh6wuRjxiE0jOoDC4X8q8RPA
	 ean44UiM7oKLF70kPVn3u4U8ClQfKyAn0/1SEo8ymo8ZCUt0I8EbRNvoBjUJLaDQ/VcgR
	 rZwUhZGcyAJK0NSwArqITexrHzql7ZXEge0qvH/uTcYXI6yzmiae8uzhcQMqWfc7diflb
	 RPta05Hq51OMyJrqmUPpjND0Q+uyb/QUJ5iJ8t/JnfWbmMKEoVQLozKMRAjb5ZdtH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795870053;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gIfvq51oA720HhwU0F1GHigwl6rmqBP3+0n65Dv1fLs=;
	b=QXOEZyUL4prE3ZmdIu/VfTMJ9UXAC85kssP9mF21PXHKKp87Adod1GGnHf/7K1zrbOdB
	 4exFtTCuIm2eGX/45MGozJjvYFHvn3AY5yx+E9k2Zi8ZahANhCWsh49wvgG7EuE7wgEcm
	 jQjb0Y8htioDmmvaMH0/vXpy6/YWRGo1A9ByppN5vYgWyoscL9NY+e2ZgBQJaEw09HeEf
	 dZiQHqU6XaEe90iwtuukZ3xseWCMsivIgr8H/PmB7M4FFRPqHNy1syir78Lpe7s2Eq8/h
	 y0pPtaSzlnBZfYEQKre8tOGaC5d3/uh6GnDvPe/cx6+cUn3dbIteQofXgI32FwF+e8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmQuKUwf;
	arc=none smtp.remote-ip=91.218.175.133
Received: from mta0.migadu.com (unknown [91.218.175.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896D5606A329
	for <linux-perf-users@vger.kernel.org>; Sat, 28 Nov 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 896D5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VmQuKUwf
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=c1Ffl/QbgcGiLRawBnVlHFy51A2apNsBSzK92C4svPg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795870050; v=1; x=1796474850;
 b=VmQuKUwfQJ7QACsI3vdmJByRjwBo9xeaAJrYNc0tA11Vkq+Zbl3sUaPd5JOf9fEdOM15in8u
 +bLFp5ONMcbDAokF4Bnx2gD5t5TyqcbuAqi9fR2XOPcg2sD0DLm0u6o99Hr+5WIcb9e+vMOzm1O
 d3zXhAr6ux1SpA/FW9yhP9Qk=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5187c36e3798bf9;
	Sat, 28 Nov 2026 12:47:30 +0000
X-Mizu-Trace-ID: a5187c36e3798bf9
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 12:47:26 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: tejas05@linux.ibm.com
CC: acme@kernel.org, adrian.hunter@intel.com, atrajeev@linux.ibm.com,
 hbathini@linux.vnet.ibm.com, irogers@google.com, jolsa@kernel.org,
 linux-perf-users@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 maddy@linux.ibm.com, namhyung@kernel.org, narnalli@in.ibm.com,
 tshah@linux.ibm.com, venkat88@linux.ibm.com, vpuliyal@in.ibm.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_perf_disasm_powerpc=3A_handle_Pow?=
 =?US-ASCII?Q?er10_prefixed_instruction_continuation_lines?=
In-Reply-To: <f3bd50a1-1735-4e68-ba34-f8c8862c7e14@linux.ibm.com>
Message-ID: <37618F0D-7C1D-445E-BD05-F4D7BF613C44@linux.dev>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 28 November 2026 12:43:57 GMT, Tejas <tejas05@linux.ibm.com> wrote:
>On 07/09/26 10:44 am, Athira Rajeev wrote:
>
>Power10 introduces prefixed instructions that are 8 bytes wide.  objdump
>emits these as two lines: the first carries both the raw bytes and the
>mnemonic, while the second carries only the raw bytes of the second word
>with no mnemonic:
>
>  1020900c:  0b 00 10 06  pla  r31,757280  # 102c1e2c <cctki_vi_ML_CCZ4>
>  10209010:  20 8e e0 3b
>
>disasm_line__parse_powerpc() calls disasm_line__parse() on the mnemonic
>portion of the line.  disasm_line__parse() returns -1 when the name
>string is empty, which causes disasm_line__new() to return NULL, which
>causes symbol__parse_objdump_line() to return -1, which immediately
>breaks the objdump output parsing loop in symbol__disassemble_objdump().
>
>The result is that annotation of any function containing a prefixed
>instruction stops at the continuation word and all subsequent
>instructions in the function are lost.
>
>Fix this by treating an empty mnemonic as a valid case in
>disasm_line__parse_powerpc(): skip the call to disasm_line__parse() and
>set the instruction name to an empty heap-allocated string instead,
>allowing parsing to continue to the next line.
>
>Reported-by: Narendra Nalli<narnalli@in.ibm.com>
>Reported-by: Vijay Puliyala<vpuliyal@in.ibm.com>
>Signed-off-by: Athira Rajeev<atrajeev@linux.ibm.com>
>---
> tools/perf/util/disasm.c | 20 +++++++++++++++++---
> 1 file changed, 17 insertions(+), 3 deletions(-)
>
>diff --git a/tools/perf/util/disasm.c b/tools/perf/util/disasm.c
>index e263a2a8715d..8dca703a5c74 100644
>--- a/tools/perf/util/disasm.c
>+++ b/tools/perf/util/disasm.c
>@@ -884,10 +884,24 @@ static int disasm_line__parse_powerpc(struct disasm_line *dl, struct annotate_ar
> 	if (name_raw_insn[0] == '\0')
> 		return -1;
> -	if (disasm)
>-		ret = disasm_line__parse(name, namep, rawp);
>-	else
>+	if (disasm) {
>+		/*
>+		 * Power10 prefixed instructions are 8 bytes and objdump emits
>+		 * the second word on its own line with raw bytes but no
>+		 * mnemonic, e.g.:
>+		 *   1020900c:  0b 00 10 06  pla  r31,757280
>+		 *   10209010:  20 8e e0 3b
>+		 *
>+		 * Treat a missing mnemonic as an empty instruction name rather
>+		 * than a parse failure, so that parsing continues past it.
>+		 */
>+		if (name[0] != '\0')
>+			ret = disasm_line__parse(name, namep, rawp);
>+		else
>+			*namep = strdup("");
>+	} else {
> 		*namep = "";
>+	}
>  	tmp_raw_insn = strndup(name_raw_insn, 11);
> 	if (tmp_raw_insn == NULL)
>
>Hi Athira,
>
>Setup:
>  - ppc64le, gcc 11.5.0
>  - Base: torvalds/linux master at 7cd8495c0f16
>  - perf built with libLLVM on. The default disassembler order puts
>    LLVM first, so I set annotate.disassemblers = objdump in a private
>    perfconfig file. "perf annotate -v" printed "Disassembled with
>    objdump".
>
>Test:
>  A small loop built with -O2 -mcpu=power10 -mpcrel -mprefixed, which
>  contains prefixed instructions (pli at the start of main, pla in the
>  loop preamble). Recorded with "perf record -e cpu-clock", then
>  "perf annotate --stdio main".
>
>Results:
>  - Without the patch, the output stops after the first prefixed
>    instruction (11 lines). The last line is:
>      10000440:  68 59 00 06  pli  r8,1500000000
>    and everything after it is lost, including the "blr" at the end
>    of main.
>  - With the patch, the output has 32 lines. The continuation words
>    appear as raw-byte lines with no mnemonic (10000444 and 10000454),
>    and the function is shown through to "blr" at 10000490. There is
>    no "(null)" in the output.
>  - Under valgrind, both builds report the same error totals
>    (8290 errors in 103 contexts).
>  [- A -mcpu=power9 program, with no prefixed instructions, produces
>    identical "perf annotate" output with and without the patch.]
>
>I tested only this patch, on its own on top of master.
>
>Tested-by: Tejas Manhas<tejas05@linux.ibm.com>

You've sent 5 messages, what?

>
>Thanks,
>Tejas Manhas
>

--- Thanks!
