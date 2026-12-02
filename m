Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199702;
	b=L+uNdgXfK8Z8i+cvIrPThLJEN6SIDp/78KqmMehVMZ28MqoeOqoyVR5vTVfqKzTplBOV
	 W/B0HduFxCVNp/0w+mSPSy1lb5T90KARLYcvqR3gYaVqMfc/HvUhx6S2+CCaw7Eb12zuU
	 oq++JwYjEpmo5ixU+Ot0uwsmOQjEAeJ5r9E8LdSvSTWvi2adPZyJEvq2ZrkXumLko2BYe
	 snehzHdmilz3YHrEMdrW8kEn/BVsidpw/g6u1xa15H1fHN11zLUwzp4MIcUZ56y5xodT3
	 SHh9BBwuFNmy7JKlUfcI3DWBlhIg1+LBFiPTaPL6E5n8W8ZdXwbQ5xXOCA6ZzgrM+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
	b=kf6B0J4kONrxCckvONNR4ECYgC2ojv/i9/EZoxxoD+TzupTJIw/bZtr5OyyhBSQ6v+9n
	 n4J1O0r8jxfY5xCu6CBvXoRtYXWpZIeo9MjXWlzQfjk0+i6m1v9qCm//XudAi6K2xuOxc
	 sr49X+qawBIZICBYfroSgvTln0+U9Lzwnm5TmBzVjrPoxjAxWqztwXzxemOMyXl7zk+sY
	 r9YR8pAo5nNHTWHH4N1QJXh6O8bkysJb8hSr2b3BZLUmBpzdqNotZ/67Z+TTvI322pULU
	 mSmt26zob69eSFW5AEUQVEbJLJy2Q1X+l0hOb5d+9IluvYbItvS5c6ck7d6bOAU3f+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQcWiU4I;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C38606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C38606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQcWiU4I
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso898399c88.0
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199701; x=1796804501; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
        b=qQcWiU4Icj0RyWgAHHJj510948Ef7+Js5crLSANJ+oGsiGGXjEA5RIjv/aKfO2u4Pt
         Z6bi6HUW9vOtEZ3eya1AmxMhishcImIiiQJQHwG2pq5rEfanCy16hzjCDMAtETnpJXdQ
         BTD8uWt6oMT+1aFoY6GeDjk17v9g9v9GGm5jjJrNxT9CRBV2QkpQ90UK6F5zC8yVXmje
         C2Bu17MVrTlCzLgJ1Hmyq2MYAuuRPb//7DgMvtAgIeK2WNzRAeCewNvXFO4DfeAkD3N5
         WzvnxMs5rqOITkeGwPVlhb3bxZCoCXy0e3jY41j1A4oS1tp+3okiaOteIAWlrN9hqTCm
         aEHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199701; x=1796804501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
        b=sJSlw4cOW1tRA+sCLl5Hm/A+gJdhDmCFnv3jqcd+6dYZNpFkNaQjW3vzlFE7UN8zXK
         sHBFILiiSNv2SvhS7hZXKYMlsMVJqbihZQGmeQF2vNZzg9rjyPkCE66dKLAl6oK+420b
         ReFf989FWDs6l5km3xhSR9n4Vk9RaLXqf7/0nSIiPC/ppoUY6c0ySZZyfW8HnGBUhp2Y
         wQDIMmJiY03BRd2Vu1sCUZyGjevNN1idhM6rbqHeW3iv3zjfRi7lRB7Kf1RViMqofwXn
         /JBV9MFlN9F9CzBqGPeAmk9byKTYCOT3cnatXtLFZ/Lb2u2mQsyZKiIXVwbBmRa/D23t
         bj2g==
X-Forwarded-Encrypted: i=1; AL+hErH3J8xdOwpRgaQdi4SX6oZH9llYrGlLJ8b5wUaZiQwLR7PoDKjwMNNxJWGuOSyzlp/xqEZ82LkoGdoUDHsLrtDT@vger.kernel.org
X-Gm-Message-State: APuU4Z8CTXY5Jtn+EkFNKF+pHWLj2aRrxZvJTJxkJFUfSzA4nyvT2c9L
	bJ+HTJEpoTtCX+k/apFzixSoe3HXM9f5OJ3UQPWmcF4Il8Mo10a328YVnw73/FcXfPdUcdZXiMh
	AZGMEn8q6ig==
X-Received: from dlgw19-n1.prod.google.com ([2002:a05:701a:cc93:10b0:1b5:7477:ff02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2403:b0:1b5:9bdd:5036
 with SMTP id a92af1059eb24-1b59bdd5298mr14445864c88.13.1796199701014; Wed, 02
 Dec 2026 00:21:41 -0800 (PST)
Date: Wed,  2 Dec 2026 00:20:52 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <5befc9386d80158e2437ff506a50ac20389427af.1796199085.git.irogers@google.com>
Subject: [PATCH 01/36] perf jevents: Map cpu_lowpower unit and handle
 uppercase 0X hex values
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Arrow Lake event tables use "Unit": "cpu_lowpower", matching the
kernel PMU name registered in arch/x86/events/intel/core.c, but
unit_to_pmu() only listed cpu_core and cpu_atom, causing cpu_lowpower
events to be emitted with PMU name uncore_cpu_lowpower.

Add 'cpu_lowpower' to unit_to_pmu()'s table, and accept uppercase '0X'
hex prefixes alongside '0x' in is_zero() and canonicalize_value().

Fixes: ba56a910635a ("perf vendor events: Add Arrowlake events/metrics")
Fixes: b8db070f389c ("perf jevents: Drop or simplify small integer values")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 34325e6d7e05..0a361b9bd8be 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -313,6 +313,7 @@ class JsonEvent:
           'UMCPMC': 'amd_umc',
           'cpu_core': 'cpu_core',
           'cpu_atom': 'cpu_atom',
+          'cpu_lowpower': 'cpu_lowpower',
           'ali_drw': 'ali_drw',
           'arm_cmn': 'arm_cmn',
           'software': 'software',
@@ -322,7 +323,7 @@ class JsonEvent:
 
     def is_zero(val: str) -> bool:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return int(val, 16) == 0
         else:
           return int(val) == 0
@@ -331,7 +332,7 @@ class JsonEvent:
 
     def canonicalize_value(val: str) -> str:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return llx(int(val, 16))
         return str(int(val))
       except ValueError:
-- 
2.56.1.915.g69d5ec7298-goog

