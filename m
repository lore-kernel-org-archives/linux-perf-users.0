Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996738;
	b=3YfkbmUMkE4FCVabYs7fpuamIYn+B9emBL15K7zA+xnN9ykEUnbUjiqa3VmJZqjRNREs
	 YgyjnyNF6N83KhYRFqvUxax/BEq2T1CVItsI9jHpWuQG2akiElgjyeAEavh6l5U95Vajr
	 49cLRQHxFE+lLf7Aj/gkjqhWsez4HwVfiw/CB5psE7p0CGW+Ui63pQa0HVUocbw4IiU7g
	 ViS4evajQDdBdgzm+uetZt4ot5SJOpwGTro/QX1F3U1kvON7U7HCEPZWVglY/9CcuTjh7
	 8Wxjmmdi9hQhNUbgwtZ9kebAi4/UaCuvL8qNBNClIvVJuWMSSsYqrDY6ief+07FelhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996738;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=5G3s+RX9jr2KKO4ru2urOP01ml+7AuRxls/qk1KkQyw=;
	b=3JPRUIOydqQNLsmF3FLPxXF39qczV+fWaEbiPa/1suUPqU1X2vn95LEsySj1AslvV+Zw
	 VGmCYZiddVYukEwJaADnfX4CAhXZLc6Wzm929F4c4UXOvETfKXF7vep/lNEg1U1eHNSfk
	 +3YpjdHJNfjzgCPKyPlxO1Dxo0tnvueXRe1iWxbZ2sA/Ev2PGCVAkTRBPG1EM7zhjNZ+W
	 tZBq0ZGEyiOPb9nCO38Yx4eND36NecvRegn5khyZlFGPERiwkEbmT+r7X04htypfQqJCp
	 5edULhJo3NYhbkEgMSjN0ptX1vEd0e9gMnFgcrUdHH4peZC5Ed8VbZYB72I0ermOT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1647D606A31D;
	Fri, 11 Dec 2026 13:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1647D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.100.186])
	by APP-05 (Coremail) with SMTP id zQCowACXM7lf_htrnzIJAw--.46606S2;
	Fri, 11 Dec 2026 21:45:04 +0800 (CST)
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Date: Fri, 11 Dec 2026 21:44:55 +0800
Subject: [PATCH] perf symbols: skip local label names in RISC-V binaries
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-perf-rv-ignore-local-label-name-v1-1-f41cabe3c33b@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMAyA4VcZORtYAhP1VcRD26UzUtuRziGMv
 btVj9/l/zeoYioVLt0GJqtWLbmBDh2Eu8uToI7NwD0fiYlwFotoK+qUiwmmElzC5LwkzO4peAr
 nkT0PQ+wJWmU2ifr+Ha63v+vLPyQs3yzs+wdo9zWNgwAAAA==
X-Change-ID: 20261211-perf-rv-ignore-local-label-name-8c9d2b255f01
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
X-Mailer: b4 0.15.0
X-CM-TRANSID:zQCowACXM7lf_htrnzIJAw--.46606S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tw4DZw1DJr1kXF1DZr48tFb_yoW8GrW7pr
	97CF4fGwn8XFyF9an0qF4rXFW7WrsxZrZ2kr1ay3yfCFn2vF1DXrZFqFnxWr1jvr4xZa10
	yFWjqryYgwn7AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9j14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xII
	jxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr
	1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4
	AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE
	17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvf
	C2KfnxnUUI43ZEXa7VUbGQ6JUUUUU==
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/

Kernel modules are partial linked object files, so many local label
names starting with ".L" are present in them, pointing to addresses
covered by other symbols (e.g. real function names).

This fixes kernel-space callgraphs with a GNU addr2line (which would
ignore local labels and report the correct function name) when code in
modules are involved.

Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
---
 tools/perf/util/symbol-elf.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
index 1e2716c6af457..e3405d54e6081 100644
--- a/tools/perf/util/symbol-elf.c
+++ b/tools/perf/util/symbol-elf.c
@@ -1650,10 +1650,12 @@ dso__load_sym_internal(struct dso *dso, struct map *map, struct symsrc *syms_ss,
 				continue;
 		}
 
-		/* Reject RISCV ELF "mapping symbols" */
+		/* Reject RISCV ELF "mapping symbols" and local labels */
 		if (ehdr.e_machine == EM_RISCV) {
 			if (elf_name[0] == '$' && strchr("dx", elf_name[1]))
 				continue;
+			if (elf_name[0] == '.' && elf_name[1] == 'L')
+				continue;
 		}
 
 		/* Reject kernel mapping symbols for kernel DSOs only */

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-perf-rv-ignore-local-label-name-8c9d2b255f01

Best regards,
--  
Icenowy Zheng <zhengxingda@iscas.ac.cn>

