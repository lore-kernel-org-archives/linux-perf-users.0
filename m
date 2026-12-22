Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962597;
	b=U5ElmdtzFVKBt2paLFyIRXnWjGZ3VYcIaH51zq9qBA+p+8/AEdmbsoc0Ae2933vMLk+3
	 TdwiRHV3O0YTd92sPATDnNYdjHq0ZV9zoxjTNYBeNNkiLAzTDAecW/E+f96+NsFk4/SAF
	 0cdrbnl5jHiFcQ29Wx+QfEHzSP0HPFbUsmVYnV4SPqMrw2lXmMDSylZ92YAVRM54oKDOI
	 D2M4JmLnGAxssXN2MSeYHYDcSQ3vt123+LT4FxWsYFBKEFR2Er/ibo9UmyZAadcd5W8C4
	 32DMya/ILti+Kp77eA8RoSfSTg5EMKGwHEIdVQeMqfZln0h6u2xCV6MkWBVoGmykvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Mailer:Content-Transfer-Encoding;
	bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
	b=EExIc2UOtbGfPNyOFoaZdbtatjfGqIHYitOJRqf3x+pmOQsu9+KQalGQAfKABJj5nDPU
	 TRBGV6azrBREWd5FjTstcEEKKN7qvmSA9tBxmvSvbjXOBNy3Hq/OJ8YaqQS6vPd9Qj4ss
	 3CUOf2F4kMGx+G47Npt3y5MgbtomMAvKUlG/KIgjXxRhD/77M/1bLMdsUjvUSSjYKQ7k5
	 FbT2Y8z5H1Gqw60adbF97yUhdTZTX4MUsiFHqWEI6nBLl+drBDdIZrY345h9gli8gNaGz
	 BhM6USgQOuEyeL7PWA9I4ERLWoLy4miVhGLixBGpYNgpiDsJzvbApjrbmYrO0SedoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEg8KzJm;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC724606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC724606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEg8KzJm
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so1284950eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 10:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962596; x=1798567396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
        b=cEg8KzJmK4rn0S/j89ySaNb5LaX9di1AiD00EQ0NJQ/qhOb+v/3SB+yC2iHeEOUZBJ
         VKLyg7VRemWKx4MeLfiM7QQqoFuxbrx/eO/dfoLvYpkicMlP/dadwTpFG/jxjDRclCIi
         K3D6kWrHPPjmiXoNLAMH6UltuKF+xPKR6qvspzY0MVMRPrfLi6zlQFSV+WRb38FsFMl8
         Sr70BbEhjFR2CTVIY70xnioQeoitZBr8M7NoUN21jVwSTasL/Txk6csf6eShgrIZQAby
         yd2ZJVunEomWTwiteHvXx7MbkgJA7fzzCjLS2w5vpclIiD+PJLPX3Cnuv/TLPrtyzO7F
         bt3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962596; x=1798567396;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
        b=uTMP/AqBjQOmjSnapRfuIJ4G/HaP1q4hBzEwuUaZXS0wb/9REPiYymeMLDLCrzKE8J
         kjeZTSf8ekrpQASDhuXZUaGlwMEKUMnaJrEBXFOYmXMFKbeSPulyyfdI2ISzXUQv/cWO
         vLe6OOrRNRUDj/U7+bTbqOlNu7YvetYpE7mhdc7ka+PLeqzmMcDcAefX/OJv84Dv+xVt
         804IOHptiClszUtw5R4a14/Gc5IhhAmAKgE8Y+35uuDMpOBFGGQzYSzO8Pei/RaxoIxY
         ZhGx+aWsq0hzR9pzdME6s1XiN/SCxnKf0y5IzLcq4RqtlxJanuTBatyxn9LnIHI2BmF+
         J7Hg==
X-Forwarded-Encrypted: i=1; AL+hErHmJqeSKF3iRx63QpN4DgpdVi6F8hDNtnAgyqExtodKBxh+EQuFNYUa7qER2GW2lJBsfrHAyHQAyC2YUnR/OlRD@vger.kernel.org
X-Gm-Message-State: AB4q+uE6kUQj/d4Htx6euC8KxYvkC/Uvy3/qu1w7KQXzfNQyRy6oDVxh
	eMxJRMdwMROEPOLfDA+Aqs2dF94WyW38hW7gkTucK474Ix/Tlny7RyVX
X-Gm-Gg: AZFdTZdosJjQn+uh011g8Ppb0Q9Y4IiH4i2I64NZeBp52FihNElNzuaxVkjhrerFE8o
	UwPeoJJUEuNIty25jyznlfzHJtLe5zLeT2XeK6briedLklfjBHWqDdeZdPQmQVMWr472n9LpT33
	bvTw092HtcgVAxm97fTh0wm/T8uwefuELDIF37IJqd04uKkfh+DJwKDba9Kjil40ywYk2F8Wa1v
	+j95T+7yx/xBHeximykOL8WlQu9/Shy+cIzc9JWKOPw/mpnAWE3VJ16kMl7Qd/OygfzUs/x5r3S
	TMdmmm4Tek2wiIs03Ml7E1A4MxuSW0kNHz9/lpRozMX3Ev3yaKGIwbv3cWhpPSBulCZKYgK+np2
	4Ep/MH0kWP8w72MBVSQk28NUIkNwsZ7RvfS8naLMklhVBFWx27J4JG7vreNkAgbNy/TKDTWhpka
	BqDUzytqyDPZkPqtrrVrbaNQsERaLVUucyfQdTyA6y/b5ASaa9A3cRqdwMWqBtJYzA6HvvTBP1x
	kKIyIjqzyuEPnrF+KUg+Sp7DwwtDRL73/su1qMa5pNRukRQLeF5pbDIZ7sArm0Hwll5O3eiw9pA
	1mgukwDyz6DCdgXgA6buwxktT3eF+spSlbky82F7F8M0+niGOm9kaLKbw6QJFo/3AL2jiRE4ZQZ
	kyOa+8sR+
X-Received: by 2002:a05:7300:a986:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38b278d16famr3570394eec.16.1797962595627;
        Tue, 22 Dec 2026 10:03:15 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm37889315eec.6.2026.12.22.10.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:15 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 0/6] perf unwind: Skip symbol lookup for map-only callers
Date: Tue, 22 Dec 2026 18:03:07 +0000
Message-ID: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Abstract
********

Skip symbol lookup when perf only needs to know which binaries are
on the stack, without losing libdw's separate debug-file lookup.

Summary
*******

Since v6.17, build-id marking at the end of perf record walks sampled
callchains. On arm64, even frame-pointer callchains use a short DWARF
unwind to recover the leaf function's caller. Matthew Wood reported
that demangling a C++ symbol in this path left perf record unable to
finish writing perf.data after the workload exited.

V3 reused part of the symbol loader because skipping symbol lookup
also meant losing two things the loader found: separate debug files
and build-ids. Following Namhyung's review [0], v4 uses perf's existing
debug-info search for libdw instead.

That search was not yet a drop-in replacement. It missed perf's
build-id cache, and adding the cache paths did not help if the
one-time search ran before the build-id was known. Even when it found
a file, it could pick a stale one or overlook a usable file with
only .debug_frame. Patches 1–4 close those gaps without letting
unwind-only files hide full debug info from annotate or probe.

Patch 5 lets libdw find separate debug files without loading
symbols and prevents that lookup from hanging on a named pipe.
Patch 6 can then skip symbol lookup when only mappings are needed.

Limitations
***********

The opt-in libunwind backend keeps its .gnu_debuglink fallback. With
symbols disabled, it can miss callers when unwind tables are only in
a separate file found by build-id.

Changelog
*********

Changes since v3:
- Following Namhyung's review [0], replace dso__load_symsrc() with
  dso__find_dbginfo_type() for libdw.
- Patches 1-5 let libdw find separate unwind tables when patch 6
  skips symbols. Without those tables, unwinding can stop at a
  library and build-id marking can miss binaries higher up the stack.
- Keep Matthew's optional symbol lookup in patch 6.
- Link:
https://lore.kernel.org/r/20261030193237.1440673-1-thepacketgeek@gmail.com


Changes since v2:
- V3 reused the symbol loader's file search, kept the build-id reader
  in perf inject and added a comparison of unwinds with and without
  symbols.
- Link:
https://lore.kernel.org/r/20261017000158.1178269-1-thepacketgeek@gmail.com

Changes since v1:
- V2 reworked the approach based on review feedback.
- Link:
https://lore.kernel.org/r/20261014151326.4142140-1-thepacketgeek@gmail.com

[0] https://lore.kernel.org/r/au18AJ94dUsE5PaQ@google.com

Dhruva Gole (5):
  perf dso: Look for debug info in perf's build-id cache
  perf dso: Read a missing build-id before looking for debug info
  perf dso: Check the build-id of debug info candidates
  perf dso: Fall back to a debug file that only has .debug_frame
  perf unwind: Find separate debug info without loading symbols

Matthew Wood (1):
  perf unwind: Don't look up symbols when the caller doesn't want them

 tools/perf/builtin-inject.c                   |  31 +----
 tools/perf/tests/dwarf-unwind.c               |  51 +++++++-
 .../util/arm64-frame-pointer-unwind-support.c |   4 +-
 tools/perf/util/debuginfo.c                   |  13 +-
 tools/perf/util/dso.c                         | 120 ++++++++++++++++--
 tools/perf/util/dso.h                         |  24 ++++
 tools/perf/util/machine.c                     |   7 +-
 tools/perf/util/unwind-libdw.c                |  44 +++++--
 tools/perf/util/unwind-libdw.h                |   1 +
 tools/perf/util/unwind-libunwind.c            |  15 ++-
 tools/perf/util/unwind.c                      |   7 +-
 tools/perf/util/unwind.h                      |   8 +-
 12 files changed, 253 insertions(+), 72 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.53.1-Meta

