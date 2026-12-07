Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660171;
	b=1hrh8DmO8YCzSKDgUW9y1NMQVm0cETe76s/+rpOQQLLL+h1ZblER1KetDm2pvySBjYJ5
	 wZmCub/FF0U+kF4E32JSLz71URvE0719KDMhVRzGFDy5yDy/gjPsL7lmFXZnQcCFKx9gB
	 bNoRmryf8hiFbwbjM2XTa9lYHebNkvP+Y+AURu+QwgdKLPUOGL3ZGZzi1CZXqFt/m57c1
	 woNVR0Y3PZoiN7hlBcet1FyrjdLdU3Tj3o17ynzYAAH/xJImPmFVwtUDmop9B5xPKHtnG
	 Ybn+nEWPXT/t3kYx/nP2pNquWADLMtVU2UG41Cx+E/vmMUPpw8WPGQwJPzmKify7YDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
	b=KdMfgCQVwm0g+D5gobP3Pr3A9Ov9EGEB+ldtqvL2YrIBlUo+4TB/MVrso6DNQq6PYTQv
	 pz6kx6pFyhjQv5eJITKWM4e9AHFykc8Nk1hiRqZbTbMBo4nbkBVpTerOOm7nMdWWPn3R+
	 4/BN/6UcEKf0ChbZbPIVXTgLhvLmqgQW0j9mhqUOHZxRM0eWVTHioBX+hhwug9uNMXFEe
	 uWUHlb38Tik69N7Rg097KEfg/8bXCOqFl/g8QzQiApaWf+wy0IuVh7PhF723cSshG3Qvv
	 i9w9qDoTpZzqGjNMD5IfjSX50NquZ9zRK95VojSmMXKGLVlxCze7MomD+j3/a8Tb8eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+hoVix;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C17606A681
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C17606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vP+hoVix
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b595601695so31019807b3.3
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 08:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660170; x=1797264970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
        b=vP+hoVix8YdH706QhDleDcn19uF5vbLat2YXfeQKuT2egljBF74DaJfrC46aB7MJpf
         ip53Hn6XQd+7jL14bmf8F8OoY5NuMvIinB6obQaSJEXpuogN4RIREjxcZ9LqqFLdYHpW
         VHBtTe9dIVPmp8HIFpMUCKJpaJbxM3upAQi2QW0PIP9PZVaC4N+9+JVUyrJ+F3mGA8Cs
         fBLSa41/UIEdo+XwSiosBFFu0kD9EnJQIW4RIvDS+hX8ZFk8hR+tdLrBzhfk6raYPe4D
         7ev459AEszwduoBsHEnatdcCoD/7f4zTpuf2kSEVgrFWpwn6zzXIbcky897jva0M+wnX
         uV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660170; x=1797264970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t10gTufazDneMU3Znfab2vEGosinkdp/bc4UVZ9CghM=;
        b=s7YxAVRpvlYJH5ZZb7FMUKdyVGyd0rKY+igo8JWIFnVilUWfDz0g9jO2BAwNiVqqJ3
         UPP9TzYaEVvgGgf9wVtl5u4yA+8YsP2Q+lUrXVENjdQFnQcbGfW1sv9N71P+f2VULMAu
         8pQIUBQpe+kGD9lLwwMs5iluxjW3gb3T3bamTchKf2gYjlvbRGuU+YGC5eQrPQ7DTzmm
         UCOoY4NT23OMwfLID1rU3IkUr/4kdeY9AALGQ8gYvyoqKzBqf/tpbMHcWNE2tAYvWs2+
         peRRskca8XlYkQn4etuVHQfKhr7Roos2YBqYtMtEWa6RuPv/iPsqbZqLDYZUzZUobQxM
         TqSg==
X-Forwarded-Encrypted: i=1; AL+hErGMa0ZvSuTiEOGam5x3vwbqxxZUqjVtwN48ZAL9UNnmadG+5s1AsDitv0xyJ8schTV7XOBZdkgclDeCOoYCBiXi@vger.kernel.org
X-Gm-Message-State: AB4q+uGTSuTHLIHob+2A5ALZQ1zgx3Vma2MjR8TDvzuckUkVwNIlrYpY
	6zF/YPhCsoaPd/9XJFi//NXfFh/4TfuLS1oTh2QwTHV1bhPQRx+YCHBS
X-Gm-Gg: AZFdTZd/nkKVnxV7qwIoaabVPBdS7/CWtiYzWLNxnUeJ6vr7PfHspyA+hkHhXQFho4o
	XziGY/IxiUoslLp35GinVsK/lNaBn3JWW12H5YP+DQNAX8V8qPvdmVggIR4rzzPeWIdtCaufLqR
	ok6M00EebcawknVdkVTzyM4RLtVuY9eZasbsl9iss8v1yjdclwRHwAMxYSIU/0lPHf4EbUHxoVw
	vlFxkuq5zk3MaJtBo8GOjvVBDQqBg8Bhb1dSp7EtKXlbVJyT1MN2rgP9+RhAZtCwNhC/03nr7Oy
	owCSvI0x7Wit11C444eUojE6+ARcHiQY8bExlU2KaWUXJW4nyqTmFXIFzuv7P3CE+QgHqRs53kx
	g6tnRbStQM6ufFPpGQSE/NOEmW8MQRodmFBcFsVMIyn3wlVBV/1AUO8M80w76DmRZYdylKLY+HU
	7ziHbelSkiio2ui4v05rMzzqS0oA9CgxVj75ugk/1xUEBZJwQ1CdZ3sOY9xpuiPlKzP3PPncKoB
	V4g/K5DuxQlyEOUf4DhnUvSM78IRdwzIJTR4dQZbR7oBKy4lHWD9TJdbpUKkpvyrYCqiZnFA3++
	EfZWHJI/EQ+iQ+gwl6Tq8LtosCjHPEtOzndO+Th2DHAydqh8SuUw3xaeC//avAfvkh2y7LsKX0L
	aDlAGJ58eVgDa4vw3XyL0qaprV+wP3L0N0Y1TE49hy70=
X-Received: by 2002:a05:690c:6610:b0:8b4:cb03:c8ed with SMTP id 00721157ae682-8b660d7972bmr40484597b3.46.1796660170043;
        Mon, 07 Dec 2026 08:16:10 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:09 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 2/4] perf python: Add clockid attribute to session
Date: Mon,  7 Dec 2026 16:15:59 +0000
Message-ID: <20261207161601.1483420-3-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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

With perf record -k/--clockid, sample times come from the given clock
instead of the perf clock, and the clock is saved in the perf.data
header. perf.session doesn't expose it, so a script can't tell which
clock its timestamps are in.

Add a "clockid" attribute with the clockid_t from the header, or None
if the default perf clock was used.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perf.pyi | 1 +
 tools/perf/util/python.c   | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
index a206501c85d2..0fefeeb9a46e 100644
--- a/tools/perf/python/perf.pyi
+++ b/tools/perf/python/perf.pyi
@@ -501,6 +501,7 @@ class session:
         ...
     e_machine: int
     is_64_bit: bool
+    clockid: Optional[int]
     def process_events(self) -> None:
         """Process all events in the session."""
         ...
diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
index 2a9eb3fccb40..4e79b1e6ae4f 100644
--- a/tools/perf/util/python.c
+++ b/tools/perf/util/python.c
@@ -5326,6 +5326,14 @@ static PyObject *pyrf_session__getattro(struct pyrf_session *psession, PyObject
 			return PyBool_FromLong(sizeof(void *) == 8);
 		}
 	}
+	if (!strcmp(name_str, "clockid")) {
+		/* The clockid_t of perf record -k, None for the perf clock. */
+		struct perf_env *env = perf_session__env(psession->session);
+
+		if (!env->clock.enabled)
+			Py_RETURN_NONE;
+		return PyLong_FromLong(env->clock.clockid);
+	}
 	return PyObject_GenericGetAttr((PyObject *) psession, attr_name);
 }
 
-- 
2.56.1

