Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400418;
	b=Q5/DCVsWWPG8rwtG+JHxpJ0DJAHfW+7gLcGFl9SOKIqtgXPc7F7DawSozfiI1MkVeJFU
	 DdPv3fD8ncaaWLgrgseicRjdlq3rPtneC9+xFlmqQsaSOyYdm2xOWFuRLcDKkv2fCIlig
	 2b/uJLsNJyS8pb6ihhOOsc4kD6i9edvzME6pny98Qz6oAvQw9iLowO/+pTutZ+53tSyZJ
	 Qb5pEOFeVhE4G6rCBsbavkN4v8FsLXopV12tAs/52VdHxDjfQVpJ0aWJ4K9EUwkh3254H
	 bI2ioW/ZyFmJ9OkSgEIfCxtbgfQRieBtRPO/VpC413MPuli/HPD681nKU+7jR60V0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
	b=ArB6zc8DTT7MPfnBywl3un05DUk5ICn7mCHdjsZYj8pOPFabfcgL5ZIACdfSXVROAGmH
	 f6P6UbTrP+YqNlEm54lQ543VKQhpgFoCSJSfPz8f1RWjPV2Uof/MBJ7Q+iUJ1A6KnTCBn
	 mB5Iyg6iOXk6XVLCtkpkPZe9fUvk73koCQWJxtzhAMqoUBDQPAgqjAWIRvhcGoV5Quuhz
	 +PDj8TtqZ0qcQTO1B7DZukeMZGPlH23utTGG3fIWJCyhei6dfTjOJw5X/1nhrt4TbHpmv
	 uV8LtnWO1YMd4tP/s+EYcM80zJpHnkt6gv40kwzDvHtG5BwWRgbO92QhX0YVmzhumsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dPOqMUyI;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD91606A329
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD91606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dPOqMUyI
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4fb73e868aaso1713494b6e.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400416; x=1798005216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
        b=dPOqMUyIaNy3oW8N/eB9TSDaQnfZdoYvFxOvEG593oYdfiEK8voLeXCy0jDypHzvIo
         J7XWPSzFPbhDxMSgLtfiujuwljVJquZ9rj3O5+EX1ZTY7CMnhPGddPScZHjd6W4iGOwz
         0erYBrgNpPXV2SpQgFi8aRjMUvrQIZDp6wLKUddyXJHJQzEQp/SeK+btdy/JaPO9kVr0
         BvuNxQdf+DXZzw5ixeoN3ArPS57D5c5bsLlLScA6gmILtlFqibzbyZ/kaDN03dcOXjC+
         alRoUjRLwMe2b/8x5Hfg4EQ+pgi2eNR2B9qSy79JyLeQcNzLFMPxI4BcdNcZ87i52Uq/
         P/gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400416; x=1798005216;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcppKMJHLzUl7HA/vx4GDZCpE318rgSJNRP5P9FjneU=;
        b=zhBdxY9iVAnmbslYMXACyLLp25GkYrGSJcDxW/iqqxsMjbL6k+zGGh/khnl4C4oYbw
         6eGdFPAUCK/eBZnDBFsXgzFbW5T03ZdYcucQweWMi8bPY9IQZZqHYayD4hYczpo6cpvZ
         AHsCAXftaMKzpqMjHn7Fm4uj6AXnclMgqUc83oge94YfTHtbhzFTjKaEyPgKBYadejsj
         aPMeUQvsWREW9trHy6v74PaSOkLJVRA3I1HtP32JzOiuRQFpttWrW3iBKFquvpn9rGOT
         s/hmrPLzr3DLWTrNVtLm/rwxB19Bie4/HzXsxOItrEGCV8XMpFMSdYLEdjIbTszc5OXp
         4GoQ==
X-Gm-Message-State: AB4q+uEvskx3UUD9OwRXNtaoz35HbYs2M/NIv1hj/VwFM4uzBoOlibx9
	7gsNEBSv9S59JvtrZV2QlgGm0hQgiiTbRvF/cViDsVIXd225uxhHrDxCfLXc0STiqTHSWLjtBUc
	dNwD8Ty09nQ==
X-Received: from oapr4-n1.prod.google.com ([2002:a05:6871:eb84:10b0:4bc:4be0:8187])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1992:b0:4b2:8d7b:41b8
 with SMTP id 5614622812f47-581f1ddc7c4mr1896420b6e.18.1797400416165; Tue, 15
 Dec 2026 21:53:36 -0800 (PST)
Date: Tue, 15 Dec 2026 21:52:56 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-8-irogers@google.com>
Subject: [PATCH v14 07/24] perf thread: Keep addr_location alive across
 dso__data_read_offset() in thread__memcpy()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

thread__memcpy() called addr_location__exit(&al) before
dso__data_read_offset(dso, machine, offset, buf, len). Dropping the
al.map reference releases the caller's reference on dso, so a concurrent
unmap and DSO eviction or deletion can free dso while
dso__data_read_offset() is still accessing it.

Keep al alive across dso__data_read_offset() and call
addr_location__exit(&al) after the read completes.

Fixes: 0dd5041c9a0e ("perf addr_location: Add init/exit/copy functions")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/thread.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/thread.c b/tools/perf/util/thread.c
index 8fa5fac9a8e7..4e85f6b599e7 100644
--- a/tools/perf/util/thread.c
+++ b/tools/perf/util/thread.c
@@ -673,6 +673,7 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	struct addr_location al;
 	struct dso *dso;
 	long offset;
+	int ret;
 
 	if (machine__kernel_ip(machine, ip))
 		cpumode = PERF_RECORD_MISC_KERNEL;
@@ -694,9 +695,10 @@ int thread__memcpy(struct thread *thread, struct machine *machine,
 	if (is64bit)
 		*is64bit = dso__is_64_bit(dso);
 
+	ret = dso__data_read_offset(dso, machine, offset, buf, len);
 	addr_location__exit(&al);
 
-	return dso__data_read_offset(dso, machine, offset, buf, len);
+	return ret;
 }
 
 void thread__free_stitch_list(struct thread *thread)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

