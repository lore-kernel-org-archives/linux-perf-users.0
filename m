Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373017;
	b=CMxBApNmj0KgYFVtF+YmPBFTwtV5woY8IPHWoN0YapK0Wokn3OsV58vN3MRNOw1KsGD4
	 ZdfkortFvuGKp9E94ohRzWbIQJPQZA5mPc4Ksd8rLVt8FmJLec5blWBBfI/vIFDHLxqVz
	 QcOwME/ScfrNl64Te6b6J6ny40o8ladvmUZOBo77VJKKcwBUycv1WuZY2X4ve3V9/VRQL
	 O/Fq/0lYJ5IIN2vmppb4ExXOVLCsJ01CJbw9qYbh2pRKB1W8BRo26y6GmV3LWeZcsttOj
	 8R9i1AD/F/w3cB0S7pYdELb+X6H7vHq3iFB9qaS750brqqisG8E/cegoIEb1PTtVQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
	b=JhExXGVg4ZcVMZIMGmQBzCI45uX5cqq6mYRrDIdHNOJ5onosp98XfOBULTvuScldcelh
	 1c/XxEcrG3lWSqsOdWE7Ou55yvbb8veIHWOxw1StZ2xF6hLnS9NuTEfdSLnRa4turUyKJ
	 X4b6WqVbyQ4j6m1XGlFMwrCDRhx2c7cmIsFqaSBu1cSCUpkg2thmFXdvMdOVWzRQKq+aq
	 mgkv2fZOqVmeLNeuqzG/CxC8CSCUzeYISzVwf/L04iEjnlNC4dHU3DjIoyZtTaUsehzOJ
	 im7f3AIIcoMMNocw6zAG3QkeB15qGTW7Vb9Mp9EzJUgRC+NR60kT+/e+I+ZkfNlVciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217B4606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217B4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56026665960so15924821cf.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373015; x=1797977815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=WhmP13wJAvM/sd+uicK4DQwsUJvJbAnvFmsD8UenzC3zDnsgQIVLrDM719W8yKlrTt
         vdbwh7w1oQwKQJD/mro9GRdiSaRiyMR4mzJfjT114ide8IKVPSryF2Ck2tFVq4B50ycq
         MH9R6YjsCuGTtOTO64j8Zv3lRXde2sgCgz5ec7eFsqTgEFnuG2ra5R/51SApEJvq9mJa
         LT9gW+ZKnhpZ7TscrDTHIXmWQuIN7vcO+dZtgeWtQOQEDYzE9uGJqCDCa8uNpH0kgjMW
         ugGk69Y6YvDJd2eaLY/5qmnhyiCCsqTTMyETfZRWzwp/aDfF544/iSzrevee5FCScOTh
         X3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373015; x=1797977815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=FRLU9P4pCPg8FLc+cTRmYM0mPr9TzW+FOWT7iCfw4NxBdjGsNI8qNJhd0MOwhD3cKB
         MvxmIQilYphgsmHmoFNufEFJNndtfEzUxFDcpECPR1OlCoo04ZsZtdWT7eysDGRL7pmA
         Q2WnK0RWWj40s2ZdX2NBbB0kuyEqUx1Z/u3LAQgH/dGGzpg/fCPl284TAJYZJ+J2G62A
         LnZ4GipOWh0r60D5JO56vM7ktmw2hO1DUetYSB8T2R8svHjEc1GVMEWl/klxcaHOF+RT
         sw2B6skICpztTqKXcbeFAM9UNRzV3MZgJjHlJxrQ87OGG50056mlsclTZel+6Pf2TUyk
         HIgQ==
X-Forwarded-Encrypted: i=1; AL+hErFrMSDlvBye7urPVB58TNJ9lxJ6F6FuLZFPYyRVJxdTEN0eocFLQfqbceaaIOzrA8RFYEH+liOzGmehS0+9SR3O@vger.kernel.org
X-Gm-Message-State: AB4q+uHft1PfezoyLPtrR/ZO+lnh2gWmU1tpqSXMnGCgrR6jKrzigpL0
	L41bYnx+7LEX6XI7YkbhWgAf6asUCuTaepujhZ30+Pp8voHSSeySeJnH
X-Gm-Gg: AZFdTZf/USFQl5syNcLqHCqzRHOxP+ej8m7RacMF6AEfDLOyhiVXUbwEkuVzTKdf86A
	AOjPGD0TfCAmZjgmKGE2/ANcpQf0IG+tAycBlZUU9LVIlbJlU0SofUfiOKXUIAfbB23VRph6GgW
	UYIHWdnPVe+N2G5lzQH1Y1kQ7tiwl9T3QJYVAnww3PWzOiJ9ENNZ+OFwbS2D4K1PNZmX5wM9AZ6
	O31PH+3giAbVYhRShEVSBA0N6LxEooW5Jcun3eQgXo76mC48MBgBWoMvhSMhOn0EDbtwa9jvNEq
	ofySTgHJ4oZnbkqAF2T/jLDFww85UnaLOzj4BA4uWjTm/eUFsMzS1pdnR74EgsEGp+iAW4F1FkP
	Z6DV/hDDvG+yEu10ktC/5i5u9uRNwQv2hLJFByMKE0Q+OXvqP8E+Ecs6AbasMmPjexDcbnq+KS3
	tTVtimTpBQ8U9Lk6k1ba4IbqAs4UXlNrJJ3LGMvDAl2+XzmM9EQknHWBk3U0YssJvz6KSatHy+t
	2EVfvXLZbffL3YHuEMAbZMHO2k+KlEIwqmil+RT2EYMyaruupmz2UoREaMU40Ni4IZP8KTnvgt4
	AT8ZPP6NTogyOEa1KBUxBGJyLTl8nwjLkJ6x7ENZJkEh88XASnL7j8HKj7fI3ejJcsWv9x2pwAR
	rKEHyL46M8qd7Wmh1HRkc/47DZA==
X-Received: by 2002:a05:622a:606:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5603fe01a3fmr1690051cf.27.1797373014910;
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm4864301cf.17.2026.12.15.14.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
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
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 01:16:52 +0300
Message-ID: <20261215221652.95-1-ndokutovich@gmail.com>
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

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Check that ref_ctr_offset lies in the VMA file-offset range using 64-bit
arithmetic before accepting the VMA, matching unapply_uprobe().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..02d532265e19 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,16 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
-
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	loff_t start;
+
+	if (!uprobe->ref_ctr_offset || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	start = (loff_t)vma_start_pgoff(vma) << PAGE_SHIFT;
+	return uprobe->ref_ctr_offset >= start &&
+	       uprobe->ref_ctr_offset < start + (vma->vm_end - vma->vm_start);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

