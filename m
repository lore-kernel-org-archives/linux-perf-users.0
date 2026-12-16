Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429124;
	b=APPgg1dJxdVK0I3iknX8im5hBwpoI2qeLEPPggDz9sP/gUod0Z21JfCQzO/lG5EbriFc
	 G7SVXDzvoPl9eBRTY0XJVBiZhTAllOrCTj6udbkxmNpA/iDmWz7CUERo2wNPhha5sfyyO
	 Bro03dh/S8CUXSWA//BOHtk6LNO5eAXlESCHP8wpHA9EKO8Q2N6hOLVePIFl0nNLHhJ8E
	 g+m7+fFp7d3u9H5abMa5o6PKI9CgjgnV1s0V/co8MDRMw3QDu8QB9+LCv45T8hRw1E/po
	 QtYgt1C5gnQt2Nt2A8Mhz67h0nfVQbfwvxWrOM+AIRYBSVRJ81Re/IAqrYSd9jdGhig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
	b=ah7zKJwirrzRzPNK/7weg7kuyDFEfosqQakZE1GYNpuCHKwlPlNs8449NKugxmkLNKtw
	 P7FcWFDlx7gYBX3uEx0Au608+S7pxAFYth+wUAklKeebljT5q7xGFJgcREaAM48FNWH3E
	 d0Tqlt2e/9TWhU5GusJSJBVId4qzV7x00GDX2YQWK2ktap6BZMA32t2lxP+yJBc7eE2XQ
	 7VBaDbqEMXTnvQR9L49KAOi2YKHC0GSe1ofBGQy921cTOgk7SUoBZQ98J0sXu+tAU0uc7
	 +OjWoMI4+myGu9FSjKKrwFw4u72dUhVtj77lmLe02WEXefyHir0QbnLYYVRv/puZZJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX7gpf8m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4F9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 13:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F4F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX7gpf8m
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d59aa5d2so13486636d6.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429122; cv=none;
        d=google.com; s=arc-20260327;
        b=GBgD3iH1mpnQn0hZnjoaoHG92qwTCquhlqtGTQJGQjQZYqJOVxzXnlc59P9Lw5xmni
         SiaCns3F4Oi1YbJHskXChcUbDzZR7lPRv7PYH48tgxkKLQKzPSCrjhStLDyfgBfqNAXc
         VcdzpAAluemVXYFjbjWrNj4yB48iGEhqcfVcK+65Q71ZhlQpkmqP/8/Mmz5WYT/aDZxf
         tg7PeUE/DtuCoWiDfzTJSojz6LIljtkIuxzV+T9z87u9ZK0C7aeHppWbjDvQ8xjHxNbZ
         uehuwRfZ04DUNAreEdRHCHHhMI7g9WIX63inbp8E7VTmbWfydm8K4kDsJIig28Aclq2T
         J3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        fh=QlyaNSKiP1UY/t1GXbZEpxUsSpOzy7lo3hFyznR03D0=;
        b=AHb3z1IMAfECN2Dz8uQhvadcN2oZLrHVfJugYNmfsxBeKuFH97JuPzCNf7UBLUiQzl
         AWD0yYg/yMIMTG98irfuwOtZ33Phg/a0OLZXwGusJkFWeH3kYJfCr3jwimOl9DqPkixr
         o0DptJQhmB31WLzlE/9p5JKDWwXn6CmSKj0VCmh0sECmgCW7TJ2bwx0IE16Ho8a1qyp4
         xlRyhUhJHjL02znbHBjZMI4NOgVIHs/KvpjzYidYhdwBrt3jMitdIM4R4iXGHhHaFXiw
         iaQ5q5WXzmK4kRnGxGKaLGefmMMbRNXjISq5cffBGg636wJ5WcMvyntxLa0tkMvpKW/4
         gnEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429122; x=1798033922; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        b=YX7gpf8mEQZCJG4tqhjgjLimrvHTAaG6BDzBgJ5fVykGw1hVClXwOT9mOHat8pODJy
         sOd/FqB/Tt7xID1DTz2HvQHI2UwadSxXax1zrgaEkjKzLCxBLMAtPP6f7Pna+nEKV5C5
         yXiAIsfsjwB+b4Im9sSfHOAGrJrp2/ZQOXgRIfNZm9PXFGrDdwMCAbK4031vYh8kPPen
         B+ywvo4TEUAZcV0c5gsWdND0SLqqGEtfpp5SIstI3GODhvXrjcx3ySyHesY54x2Zfcd2
         3+cj8kVjZ3J/XUgFFuSEJLy0amsbqfMyrKSoGF7PFpmHqNRctx1f7VKQnUQBhpl/I8Hu
         kJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429122; x=1798033922;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rGfG5DNIq4Ye2YYhwlhMxibWMnN5HKWUt9E9M8lPB78=;
        b=JGVS9AmTfEdzE28gDWMPusQ1svrd/ALzOQ9ULqzdfudDaom6R/QWR9RLZater0ITtf
         jemPoV7SCUcse+CwGVQEgpavV5j75c5d5BvtL532wOb83g90oL2pgwESm7kSPMDM3LM0
         paOhZkLE6d9yoCKofxXFXBDpHrlSRhRphVbyRyOoOdfDslUAJPvQXHVb6XnYV8fiVC5N
         33qlui74xPdO9hj1/YJ/tLcNcLEMYyhS2+5v97ORJh4qb4xCS24gLwMgzBNBiPrNbeEL
         Ak1W3F1OGwEiq1XiCxpg/vde+M+ZEQH1oQ4zYDlyFzLA8s8gibHPUQ4PCVzzy4neIf5y
         tvdg==
X-Gm-Message-State: AB4q+uGuNliOjBJnhDdrcDC+4+WqAWZM8dnb/GN0F7JCRmte45KRFBux
	+4L7kVezmKLdV/Jeef46e4dmCTwWymYqT4Std6CUeTDJYi2UN7//Bg07/j4pyfPnjiyrss/LsqS
	ggoxulOcK9jLyzD7Nsx6s3+IvXZelTLw=
X-Gm-Gg: AZFdTZchYOGLn/TmahjgvXTxLIyyBBuZmOxwutwwrEy8yVcYYpuovbj0FBpcd+f/Jo9
	2XNTiFhgFW40njdfYG+sibqN2OqvfVdBfX58IheVxszOpYusvMHL8gt/3ZTnXEwj8ZGi8tSbdFx
	ztDbCRDQHZ1k6ONd9ZJrEsohV1p0UxCf29GIhL5Qh7+s5Q79bsfNLTqoBkE93/dLFh5I4+K5mrI
	dZe3xISHDoaNQh8O0lyjbXlSyMmFE1RRzYUF9di8VHV8BqyOfZCTTxGh3tfKTr+rFjbWrH9qkEF
	r3uGQZzcBnX9ZdHpGCbfs+koBr3wYCA+RrUSxmeYzrjMWLDbyy8Of3SJT4Gq9YGFYM1ZWaX5/mE
	28NSHIRX5ezGXvDM/oUimzugukY69PIY9517YLLfbm6iAx3yfBUOodjhPdQo=
X-Received: by 2002:ad4:5762:0:b0:924:3044:757e with SMTP id
 6a1803df08f44-924363c9cf7mr48342166d6.5.1797429122366; Wed, 16 Dec 2026
 05:52:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:52:01 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 05:39:49 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yue Sun <samsun1006219@gmail.com>
Date: Wed, 16 Dec 2026 05:52:01 -0800
X-Gm-Features: Aa3M54rNeNeaDEAxm8cK_aUkY3brRBtE-vqeGEHR-mnvtkut4mlc2bAfI41k1LM
Message-ID: <CAEkJfYPj0S_X0YRwFy0JmeM+GBAk=tGfVJ9hKFL5wTfy4TpEiw@mail.gmail.com>
Subject: [PATCH] perf/core: Keep the file filter count in sync with the list
To: peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org
Content-Type: text/plain; charset="UTF-8"

A failed address filter replacement leaves the old list in place but
resets nr_file_filters to zero. Successful replacements can also
accumulate counts from earlier lists. The count determines whether
applying a filter needs to acquire the task's mm.

Count file filters in a local variable. Publish the count together
with the new list after parsing and PMU validation succeed. Clear
the count when freeing the active list.

AI-assisted review identified the mismatch. A host-side test of the
extracted parser and list operations confirmed the old behavior.
All 19 cases passed with the fix under both Clang 18 and GCC 11.
Hardware PMU integration was not tested.

Fixes: 6ce77bfd6ced ("perf/core: Allow kernel filters on CPU events")
Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
AI tools helped review filter replacement and draft the change and
commit message. Codex also reran the host tests and rebuilt
kernel/events/core.o with Clang 18 and W=1.

 kernel/events/core.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..9b0eabd8fd20 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12064,7 +12064,8 @@ static void free_filters_list(struct list_head *filters)
  * Free existing address filters and optionally install new ones
  */
 static void perf_addr_filters_splice(struct perf_event *event,
-				     struct list_head *head)
+				     struct list_head *head,
+				     unsigned int nr_file_filters)
 {
 	unsigned long flags;
 	LIST_HEAD(list);
@@ -12081,6 +12082,7 @@ static void perf_addr_filters_splice(struct
perf_event *event,
 	list_splice_init(&event->addr_filters.list, &list);
 	if (head)
 		list_splice(head, &event->addr_filters.list);
+	event->addr_filters.nr_file_filters = nr_file_filters;

 	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);

@@ -12095,7 +12097,7 @@ static void perf_free_addr_filters(struct
perf_event *event)
 	if (list_empty(&event->addr_filters.list))
 		return;

-	perf_addr_filters_splice(event, NULL);
+	perf_addr_filters_splice(event, NULL, 0);
 }

 /*
@@ -12231,7 +12233,8 @@ static const match_table_t if_tokens = {
  */
 static int
 perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
-			     struct list_head *filters)
+			     struct list_head *filters,
+			     unsigned int *nr_file_filters)
 {
 	struct perf_addr_filter *filter = NULL;
 	char *start, *orig, *filename = NULL;
@@ -12358,7 +12361,7 @@ perf_event_parse_addr_filter(struct perf_event
*event, char *fstr,
 					     ->i_mode))
 					goto fail;

-				event->addr_filters.nr_file_filters++;
+				(*nr_file_filters)++;
 			}

 			/* ready to consume more filters */
@@ -12389,6 +12392,7 @@ perf_event_parse_addr_filter(struct perf_event
*event, char *fstr,
 static int
 perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 {
+	unsigned int nr_file_filters = 0;
 	LIST_HEAD(filters);
 	int ret;

@@ -12401,29 +12405,24 @@ perf_event_set_addr_filter(struct perf_event
*event, char *filter_str)
 	if (WARN_ON_ONCE(event->parent))
 		return -EINVAL;

-	ret = perf_event_parse_addr_filter(event, filter_str, &filters);
+	ret = perf_event_parse_addr_filter(event, filter_str, &filters,
+					   &nr_file_filters);
 	if (ret)
-		goto fail_clear_files;
+		return ret;

 	ret = event->pmu->addr_filters_validate(&filters);
-	if (ret)
-		goto fail_free_filters;
+	if (ret) {
+		free_filters_list(&filters);
+		return ret;
+	}

 	/* remove existing filters, if any */
-	perf_addr_filters_splice(event, &filters);
+	perf_addr_filters_splice(event, &filters, nr_file_filters);

 	/* install new filters */
 	perf_event_for_each_child(event, perf_event_addr_filters_apply);

-	return ret;
-
-fail_free_filters:
-	free_filters_list(&filters);
-
-fail_clear_files:
-	event->addr_filters.nr_file_filters = 0;
-
-	return ret;
+	return 0;
 }

 static int perf_event_set_filter(struct perf_event *event, void __user *arg)

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
