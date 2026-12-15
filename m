Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373007;
	b=UDnnnoCBjRwuLNcQngU2iWfb4vHrHtcfJHIbS/e71Q4nkVBuRFahZfnmsoLpuiPHYO5T
	 GcJQM9rKHtOFxOGWRoo/A5Dr/AfSrjxmtxpIlU8xYph4ff1ZCW5gZ7OGQb62sq9aj6JNB
	 qFIgHMZcmbKwlPxzfJR+d7ts/SjIoDNov7lylw8bIBAe5WkU8vx4WVRprpG284xNoY80h
	 J8fvTRorThIJEtnJupOcL9fY+v7FzjO1iAkTJVGE6wkUc19as2hcZgR9fweeu7SAuQ4ok
	 mHGllAkwQCsO4+Ph6zOlEbXWf4nzb9uNZfdbDk4DKEewnU+cPKEKxFao+aExHLkxMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
	b=Vcclg1NrkxJSGgm/iYTfZJCRX8Y2dVXpOEvU7DB9WB53nMhIphxpNbXcdP+t0lOyCMdk
	 fq6u/ialBZDOb7644/o6ynv9aQkZN5tXDjCgdxfzQmcGDUPUxpzRMdRgkwrph6uDHVE/R
	 IivaL+26NpUpF2KFbxQvdhWXgmY93CbIyKApZ4+/1EZpTbaqPvsXfvw0FpYqTv+Jtn4QS
	 tXuAA1OugeCpppvix+JASlPqAwtXB6/tRw/l75/X2N3nYARE98ayExJwUtZX6wU64Kcn1
	 7AAyWs4yZBxypxIo2NTb7mKkLoR0wpoGLL0n7/CLOn9CqiMdsx1shC8zGQu8FwBIfqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6794B606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6794B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpH+URkH
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55f19d45cf4so13252381cf.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373006; x=1797977806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=tpH+URkH5RW9nlPne0zo8TmStnfKa77M1+kIFUGc8FLl3L5gsf5yaMcl7PxS/BRR89
         VTNKWhI3eFzsghWF8Je968hx3d4V2S+WbuID+tdAhkDtzRVLZrimKa9ZvWbiqdf2fNrs
         HTr4DnV1zeZVoN+l+AXFMLLlDC4p1BiwDDbX/QM2GkrrTUfjyOdeOX5bH87DxLLi6Q20
         NNzhdTsYVwgqK7qbqYg5liA59GHCfW0zo7I9FfoD3HLHeJMKrFg3cs/kjcL36z0UnlHe
         IdvGKPMMhHOdCnb2aAAHH6UzVy8gu14bJaidsZmBEu2FLFaaMIADIBC58zFYoOVMoMS/
         ocTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373006; x=1797977806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dGvcv2mkqWAYRkCjQMMAPAPSvrGVRWquddgm6/bxfPQ=;
        b=sdhmgNdx7oKquLbF7sGhUrydTajleIleJvzEU6hS5cbj2v2AXq2VPeVTUb8RNs7ueK
         1vil6YL+pIM5JiIFRzdf3cXXQd5YS3pykxwy6xQq1Eooe1vXUbuV4sgDYmpc12GGFFtl
         xDyzZyBjGaFFBx5gOCMpeuD+nsps2BQlHzVd+GQwn2QMgDtWBvRe2h6nS0AprLPu6rj6
         JdqONaV68jUBfjIa5TXbLVBjFXxClhNQRGoGWsPZUVjVJpLyeeTKhHpX4WQhngvBnmZo
         L6nVUSasmkpgvNjeIJJ4CfAS9xoVkgSPEpevqHBUpdTLPUAQ35T8DRWOxhT3moSIRCae
         BfTw==
X-Forwarded-Encrypted: i=1; AL+hErGJ8bU2XtpFhHcBa2jwngafB/Za/R3zU1VNK8iR1pfU4sqmnQf7wcIlZGsyYiB291wN0Ce8WS7WbEANLyM7fIVD@vger.kernel.org
X-Gm-Message-State: AB4q+uEwUDzZwsJFvTj5T1T1ZBucZuy8NLU3WH90CcbnrbT8v0QLnp1w
	Rr6xOHpJZin1XixMMdpVxAGv42eSjPzhI2bSKQHLqh6enTEDsK1JYFHs
X-Gm-Gg: AZFdTZeXQPFKlPP94Z+xA6QmcGe5s/ety9L69EaRm6kFXJnpWvAskueEQZq1TbqvhZc
	/5JRh8EbpGR5BMfGFIypIX7+JnY2029eJ68Vg/XpmXbjpESMyHVeUB1bajkqEozWKDPKJQatOL6
	TxSfBdWXjjlYZktXFsfAVjG8MrX/kau2l9cONLYggCv/FGyHX2AUrgviH9VccvAT+KI4MR540v7
	6oGDMry6RDTxmRqM+eT4bySdWYr1pVQsGiUgXzMDJgqV2MqRHPNJ/hTUf8axURl+KkTJbcLlesO
	CM/4rcMdc4woZeFmn43vAh+9B4uW8zPGeeRoCK7JtC53MHLVKVIVC1bZPbV9hP4KawXS0+VgUGf
	lQXSF7LdvuZcYJHG+iCiTIkOcx7FL2UGaiYUHseIoZOpS2ODY3aBaU/IeLhNgB7c6/Hd+kFDrAB
	rfqCE/gXxJ4IpxjB2BHW054dFmkG3vsCmblPNRwA46Krq0LKm0gxCsgpsRUbCZvikTR7xgtdXb2
	JzsmLHLbtaTlWBlboIPi/+ioA6KsSAyBcg8qTUBtiMfnkihaHCz0olVN/qRf6lwxpGSBm21GUKW
	OzhwNXLSNC6LSv4TnXynsvsPthsdht/sR/PkNboMt39h9AQF6zhdlaXlTnWxnPJyUAkBamhQU1v
	TQFDCpEu6k1qwCoJoHIeKTA9/RhbPz1whMen8Xf4XNwSBUsk=
X-Received: by 2002:ac8:6897:0:b0:560:2a64:ee7c with SMTP id d75a77b69052e-5603db20b2bmr13428371cf.7.1797373006198;
        Tue, 15 Dec 2026 14:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm4820591cf.7.2026.12.15.14.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:45 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit offset truncation in find_active_uprobe_speculative()
Date: Wed, 16 Dec 2026 01:16:43 +0300
Message-ID: <20261215221644.79-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
---
 kernel/events/uprobes.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..5c089c3fc660 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
-- 
2.43.0

