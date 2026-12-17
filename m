Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534673;
	b=PHSIVB33AEnwviiJyHVlqYWJcDEx1hFrpP/4qGU31KnU28W3llq1S3d3ACH2qRoOP6mA
	 YW25RYhM/GMF35oq1Uk3ybw7Wgq8HyKrAsyx8KYRjhal0iMmCZmtXmfYmPlj8a1LX2Riz
	 t7e9ySb9jZPGE3JJ7fmbZLRy8z6pGHS4AF3e9488qTB2QEhm1gIhkFUCP9vf+YczIlaGq
	 iPFRr7buwFyhurMgcVQwLw3zA5yz0VQAieFOGN3lPE15GTwLmNhBQyma8s2taQUUyZT08
	 wQX/xX3iCxhX7c/St4DMxa3ZH1PgBkDfd/WtdE52/jZTz+FxIozh9NnED59FxAR97Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
	b=RhUH3c5H1brn9jDk5XWce1fvmORwe8j5XaBjgO8rIOTYBa617NrxvEdXlGwY+KoswTAD
	 V21l5GIQznmGeAPNXGZCo1dVp2hd2A7/lngEIYmsbs8GYyr7v8HI9prUdSMqXe0iPldnH
	 t1ixRL3TSt4PHfQVZLDpBf8efbJj5qYzXuva0RIFSSXoje7F0tEnBgfQWU78+iCbWRNCZ
	 DFgx7z/xpVrZjng4NsZMCzIrv4Vxd7nb5mGP95QW3RDwMrCV9ClH8XMmdUKsS2FSXUgnv
	 wllrgx+NYHHnixe4vnA/UmCRMHHEn7xfEpSVmyySENrber1FkQydCqu+gjaRbtxJTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481C3606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 19:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94de109e147so125783885a.1
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534672; x=1798139472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=FUOmx0LFQb0G/a1qqyUWmXk8otanNz2/PLDWCraPz0p/JWt0y139b3O9QCjqSS3Ygm
         Baf2yiDMwd3bSFZODj01xqtGHzMBTeMc8sOocg6Op7yeT033KiyzoEiFDoQMocp0CAfu
         SgSXz0txqVA8VspxmguJYfwQ1Qos4d6yjUK6lK/zKsUlQrW5RdbPjaIYXZUYGHbOPZZU
         q6HarbXUi6K90GVVwhp2Xm0hKFB7L858VZa4ErxYNgNWsDVzWvW9EGvKHqDY6pANW70J
         5u+pKTz+auBrEz4vJFS9rQFIDUiJokOkaErJrBPb5vPVXR+U2RCA7loKR56W1q7+btG5
         V/MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534672; x=1798139472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=e6itxfPeDznkNydorrYLwKApdUsaPm2byfQkudmHCA35+TNPPwPjj9AjJX5Pywz6p9
         BYG0nYXy5gSss53yKM1HpbyT5WIZI0NIVMqftMmeSrO/TbLSsmFdyMd6I0YXmLb7/CxI
         8rbAPkOfJrFc2/5yL6KRCjTQokXHE+oTf+JofNsWoUcMQjP7wDjIfB2diyFK9CObBTy1
         uHoBkhhZM40GZQo0FDtIWkvE0KtRVwAWqhfbpuTnqAQvPLc6jHmvXoeHApANDWmNQo0R
         WXV0/AcXfiNeiCaVsBspASLEnJTRPCWCsM0crEv6WDP4Wn2U8gNFKq81i8ZSz60NZDir
         c0lw==
X-Forwarded-Encrypted: i=1; AL+hErHrAvCp/VNf1jb7S5Zz+f5oaJNjwvPfzK6+7B9TSeisb36rID1WulCi+JpwbIbWVFz2NLg846AJeHpD9p2i8qfQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEYZolR7ivd6+EMB/SsVRPRNS3zirrUMsrYP9pG4EabDSlZ5E3P
	nlN96jRddIhgj13HeArNT+QGsSaYBANmOAuNMsepQ5mkKJ/pRFu8C0GU
X-Gm-Gg: AZFdTZefukFJrlrti1+MjYsOVbU8DlSoYpgtsBagtPUFfqt0HSnFFNrJWwWtZ8CtUqJ
	7lIpwGdW2RJuX1tvUsDwE6qHgpG6eVD0yksJMlrKXdSlAMEy8tC3uTW52e86MFJluIS/EcEtuzN
	YmbSKRQX9jSc/ixL3rpQq2yYWlSChdsw/y5kUOYcR+R07fqXojF68fGXpLp5DvpVhKcsTQsy9sp
	pP1wAEljTAn/Dfwtj/YpjyQwhrtkqyXeFL5m40j+6AX+0xTyLaGMV8cR27cM4lNG8E/il66qGS6
	NLZV89DPg/3n0+Yur95FvPA3aHDnfJBEQpsaPO/vqdodaNPuatMZudL3xA/ZOaTV/ml4LKQTsjY
	WuyTChwWSQuduvoZ0M0yyQoc+WHyNZP2PpEkegbIomRUVW8D6eMpAi/glwOLyNFn4/ih300iN5g
	9DK1fjeZ5b182W0UsTSqgDP/Sv80JEjR1r6wkYnuk1RV059Rwo93jjfEcG+0vHXb5WXufMNBeTm
	sDqX6eI4GiUAX1zInZAvCEhjW6g+NKeC3zc17fw7Px2xUR+3k93tMCee1Fuw4VSNnZ6DRqwKnpc
	58HqoJezX1uKsdaYFQ/jwe9hueL6lS11IXHwQtL0MdE74Tt+n9k5aDlg39M13d+TeCg31MGdxUv
	m8b60HDf5mW1rlLSg4aFBPRMVkg==
X-Received: by 2002:a05:620a:2808:b0:949:c454:291b with SMTP id af79cd13be357-94e6e1faad8mr853709385a.37.1797534672286;
        Thu, 17 Dec 2026 11:11:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm369075885a.15.2026.12.17.11.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:11 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Fix 32-bit truncation of address filter file offset
Date: Thu, 17 Dec 2026 22:11:09 +0300
Message-ID: <20261217191110.35-1-ndokutovich@gmail.com>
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

perf_addr_filter_vma_adjust() computes the VMA file offset as:

    unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;

On 32-bit kernels unsigned long is 32 bits, while a file mapping can
have a page offset large enough that the shift overflows.  The truncated
offset is compared with the filter file range in perf_addr_filter_match(),
so a filter matching the low truncated range can be applied to a VMA
mapping a different part of the file 4 GiB or more away.  perf_event_mmap()
in the same file already casts vma_start_pgoff(vma) to u64 before
shifting.

Use u64 for off and widen the comparisons in perf_addr_filter_match() so
the full file offset is matched.  Replace the endpoint-sum range checks
with subtraction-based half-open overlap tests so that adjacent ranges do
not match with a zero-length range at the 4 GiB boundary and endpoint
additions cannot overflow.  Use min_t(u64, ...) for the clipped size.

Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/core.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..0ea60e68eab6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10074,7 +10074,7 @@ static void perf_event_mmap_event(struct perf_mmap_event *mmap_event)
  * Check whether inode and address range match filter criteria.
  */
 static bool perf_addr_filter_match(struct perf_addr_filter *filter,
-				     struct file *file, unsigned long offset,
+				     struct file *file, u64 offset,
 				     unsigned long size)
 {
 	/* d_inode(NULL) won't be equal to any mapped user-space file */
@@ -10084,13 +10084,10 @@ static bool perf_addr_filter_match(struct perf_addr_filter *filter,
 	if (d_inode(filter->path.dentry) != file_user_inode(file))
 		return false;
 
-	if (filter->offset > offset + size)
-		return false;
-
-	if (filter->offset + filter->size < offset)
-		return false;
+	if (filter->offset < offset)
+		return offset - filter->offset < filter->size;
 
-	return true;
+	return filter->offset - offset < size;
 }
 
 static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
@@ -10098,7 +10095,7 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 					struct perf_addr_filter_range *fr)
 {
 	unsigned long vma_size = vma->vm_end - vma->vm_start;
-	unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;
+	u64 off = (u64)vma_start_pgoff(vma) << PAGE_SHIFT;
 	struct file *file = vma->vm_file;
 
 	if (!perf_addr_filter_match(filter, file, off, vma_size))
@@ -10106,9 +10103,10 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 
 	if (filter->offset < off) {
 		fr->start = vma->vm_start;
-		fr->size = min(vma_size, filter->size - (off - filter->offset));
+		fr->size = min_t(u64, vma_size,
+				 filter->size - (off - filter->offset));
 	} else {
-		fr->start = vma->vm_start + filter->offset - off;
+		fr->start = vma->vm_start + (filter->offset - off);
 		fr->size = min(vma->vm_end - fr->start, filter->size);
 	}
 
-- 
2.43.0

