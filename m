Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796216368;
	b=DZwPXdDUh417BXIeXlSWLAI2JkvQY3cK9NSDbQDnCJEZ3M3ENrwv/E/1XOb/5Hcd00hX
	 FCrq+f21KyH6FDVBc/fdxecPCJ7Sg3HLWVN1C/C/XvGo2zdz5IMUrW4z0Q23OhiLd7ORB
	 efdzymLLeKR38wCxMv3mKrUlV/pRn4J9RRWbv1ItR1jEjUZuC1OJhzfyh665eblkMMDuF
	 NjANFfGxv0dpFjSoHyidELJoh4EYgU5RErEfSq/mJYxZPvfWQNDNAb0qDyONzq6AEl5i5
	 6/ZHbk1eniUmm8CjXuS8CHIh/aUkgPiybjsvUim8L2ex4SP8rJfUMWQbo87qVj9mSNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
	b=dOHA0TXjrllXYmYMtTKdNtmzibaCZMOUEgeg9U5XCrmd32mUdCBccVJc/dEYPh++0d1q
	 5BVRbFfXFIVwFSrDzFeeZdp34xJjsuqErk/kAR6swfe4gjcCq0LLqJzr30NQZzgRW5ZNu
	 N/1g0Kjg+C/U58f0QsQwHPFCm8OTe6eJMMwlb6yOVx/5hTexPL8ce5fPVz/y4fdqlKRMe
	 JLFqGj0uHYvZxcwrKLHKlZ07r0ZOTYgkwtfhKJPUWwoj/wz0TjcyTefKnIzpaolutaksZ
	 XbrmoF82eVZ2zL6RjfLRwHtI1Fr1ii3qeEQr0YTgYmF9SDt5k3VkMOM0h2Col8SN5NA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/kMDYLf";
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB82606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB82606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/kMDYLf
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso15679380a12.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 04:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216366; cv=none;
        d=google.com; s=arc-20260327;
        b=HvU65SFjeJHcCWIUqyWgtegyWBaLImcSfx1e3jLn9n+zSS7Skgd+YOfcPFR20tb8av
         XdE1x8wW16VnPfG3yi9BMqL9WYFRIJwUUIDNfe5ziNAKh1okJ1A847FGz73Ha11HsFOj
         3LMgkTsvxWMyB9vTidtusYQ7bm20oKtTu2t5TO0Zb/EC7C8XsgFSj/y0zhDJ6tB4+1ua
         UXm+rYqmvoPGypc7xh68ONzZqLRurBBSMfDAKPOGQ62lrJqLvbXxLHBOJX+v/rKMJBY8
         Qg+PX0VOLyDD+9yBV9LBlUoYfmnIHAEU70PB8oIALQhJkQ6IV6r9EaANyQNO4N3/zDHO
         K/hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        fh=ErIBU1RDEfFhiGe7bQdlvVr4B3BpvVousdS/moot8DQ=;
        b=T//ZHNfrUiPa2pwHa9otVBqIYZiaLG7zy7pJPm0FtTHHj2FcVrwyd/RiY8/zJsk0DY
         Dp7N8L/480YBkBOQTOVrogz9vc7qI4vYd3J0EEfO6uBbPudaOYKHJsJFWlzf8WaDzIT/
         dLO1ZI9PkS0ooyEdNbRZKwtM/G9fBJrXxSUPr2gkdVRgiC4o2AC3gdGXj1CRw1dU4Z/9
         0v/DB32FHJ0q2Dmuu3l2KaxRHZ7nDiC6W6aUk+Zr5YTFwQDUF+CZIQ60YVlaNlUy10IK
         lxHimJWUbXnbDJDyR6lFR8jjd4xj0Y1f+VEJzdszkh3NXj+bT8dqCO4QV+ac73+ZOVVG
         +m/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216366; x=1796821166; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        b=z/kMDYLffYD0FthY410FFIUQkJWC48k6BU6B8LskW8r2n4iXtn7Jpuq9X7b+tyFn4V
         DFI9GXjtivRB48cWT2PTotqdCRgqmcgZrAtvnlbFec9nyZEQ1Li8D42ueUOibN7zZ7u7
         LlJkEnoqvFS85ndgxzsd41Sw+fB0ZkPvoF2Y8MS+7fYExNCMWU5Rq8atgoJ/YY02QCpi
         Bh/MVRLj2Hbg1HDO/6/qlw6sRsZcjlaEED3jRiIUJswdgewM/9+SsRrbOcT4Gz3oEs8K
         a+fkJ67ielPpxoei3pKiUgUL2+Kcs+TzuJrWJ/ssqPIDHvOobtaisZwSTabGFnRgxPnq
         a+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216366; x=1796821166;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6HpYIMHqk7dBne3M1OUTeQ5NbvwqCfGvX+P9nKwwDGc=;
        b=ysimkrDV2kkr8hFyf9HdtAqEriNn64yID5cmaigtktgeWXsVmo9hGQeVW8pcy09nBm
         GiM8MVU4ntCz4kyG2qlqdReMFzG+X//RCAxq16LLh7zb99PljQKsUlR/QJ/wogq7cr3R
         RB3pDJ74O0KaYyd9ZYg/hUoXWzDfuuMqW0Daf39SdSzEinc30WZbERYOWN9jklxg8H19
         LCf5MZYLxo2LNMysXR+AaHq1sm1Cx3qVHi2GI4CYglhnYEIz74UtKe0UfylNBOMsh2xj
         Pmt7oJGFt6j6rkM+9rIxMNAFNofXxGcTk+Tr3oCEo3ayE3+6OJAbAjjXUo52ykWyU3u8
         orVA==
X-Forwarded-Encrypted: i=1; AL+hErFkisj+1iZhaLOvQeddrBRzAnEfGuPwh61XghQX7mueE0xBjoyJv1j3GwECgLi87wivtOKduN8vstzRv4zubmdg@vger.kernel.org
X-Gm-Message-State: APuU4Z/bgOlIVRcAqEA16jcEvOuaySpLX+2gGa0AzfxczgiCW0MVppCk
	SmrnqhiBzcy9GopqoXg22pg3Yg/eA4KzdZF4Q6KOteMzD6TyBQ93xIqrvYwRh6hAOpoVCAwPmei
	pmrOsivuuUe5JHDuegacEWJFsskWrFrI=
X-Gm-Gg: AZFdTZc9/HaYwBHALj7UnNRB7YEEZGq8fRt/AXasWcju7sp12o3ui3whxWlSJOFPkVq
	yH+D5JL2Z/0cWXUpuBWDdlQOseyPKgv1z0dbnLRhA7N3K0qe52Q5HGGaUo8Tk7V/456FNhcqFh1
	0vKuuMIlTL+RwqDwoeGC4NfZJSyZOr+YrIiPqupRy+6Mw0Qk50k4fl08XY1eyDyB0O0m+vlAywa
	Ata1aWKBXPauXkFLLk2SfYyFfp/jBzFz+X6gR9+liVdQPzDyl38+VxCg1PMJpxNqicpqj6sSAPZ
	7K8mJ0ta4gv5P4L5bj677mGCFuogv6SQH9eGfotuC4BIFD2sQ3vNBJ3PE5b4bfw7VevvouTO+33
	M9vGKXBH22I4keVpp/Qmx2/zjuycEun596PRrqIw=
X-Received: by 2002:a05:6402:5411:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6ba37ec7ca1mr30039249a12.38.1796216365970; Wed, 02 Dec 2026
 04:59:25 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112235003.18608-1-ayush37735@gmail.com>
In-Reply-To: <20261112235003.18608-1-ayush37735@gmail.com>
From: Ayush Yaduvanshi <ayush37735@gmail.com>
Date: Wed, 2 Dec 2026 18:28:48 +0530
X-Gm-Features: Aa3M54q6afdGiB6C6nDm-gNEeZXWPEf7yvtKqCBeaoXSukdB1hgS37ixTuTXD4g
Message-ID: <CAPgWTUQk-RXWi0+6134dk_UbdoiFwbZs9cGPvGvZdj=e5doWTQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] perf/x86/amd: Check CPU hotplug setup and unwind failures
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, "H . Peter Anvin" <hpa@zytor.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Gentle ping on this 2-patch series for AMD Power and IBS initialization
error paths. Please let me know if this looks good or if any changes are
needed.

Thanks,
Ayush
