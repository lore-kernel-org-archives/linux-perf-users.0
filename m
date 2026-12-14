Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797226890;
	b=1kf3tfUafHisA/VjeKFT1aTkTADREcPA/ZeHOsyJb7/Trk6R8kF+K6Uear2m94/2+sWa
	 uC+rjIb1UJOSgdG7UN+03QbtiJnldH73nmI+h90uuti/75c97Glk5FDF34zo9m7OP981t
	 buFP2bTPR35WQITaujAyA8r8vwrUoZqUGv34rWbIfi8dThXWMRVhcp5bjqZrU4JgefOWv
	 uLsK1V+wlAidj/47K8WWVIlK8yY6lMeLs0Bkwswmg+QHDGQqRZN+2DmC7n4GDM0LjNOfy
	 A+ErGMSbuYSL40bQW8IABVO+acQZiDPKgOwAoT53Xd/tihRMsUz/raDKj7hG8QSSIiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
	b=XP0HQYbuM8znVSeqPNY29x/GXIPgad6xnxu+/38nusRpkw46WSJpUMagKd0DIKBhwRl5
	 7DFmdkcZ0QZJC8AdnkuVNVNdSzNddO/svsMC71aU9TOWHKlsLjUQYbbEcqBaoEoST/VWG
	 0XeJcqo+lDSFk0CC6U4Q7sfwEO1XGpThyxdiUar08BQWazHGCzfOSCF+ilLqt/okAQYrk
	 fPFNrwHrrHRwKB3zpNuHlnb4xIqa9EQn1QcQQ0Ck9LyFNXmja26uEm5OoEF9Sx11oMxqb
	 nYNRUPM+xoIYrGoCbTi4y1iqjU3FE7RpnoJW6FN6LITO3HJuxEy51NU/okKT92QNB6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2;
	arc=fail smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F76606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b62e916f9dso2366844c88.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:41:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226889; cv=none;
        d=google.com; s=arc-20260327;
        b=G8+eVh0wsoKA3YgIL3BKXbZrTja7C9W/lbJxyrIrbKwM2hP3A2evD3H0HAwuoGIu9A
         d1cHUcLBDG9uT1geVwt9w9mZ1rMbKTAk+dNI3E9wB3xuV2oHNL+vFUP+vZj22KAseN6s
         CagticnJ2WTrYFEZ3Sy88uoWmFwaqet/FieU/4Uf/CWG3J6ODUwvmhRWEh8PlKJTtdQc
         vCHlghhYaWbY4u/+NU8mppqKl4qJwObrA5jLKK15GGlZXotU1o8j1nToAa2IE5smb3vy
         NToe2Jnb0WCUj8FS1p6pJ0CAhrtPrbzA1ZJUwrCaMp+sdII/8TjOBIZkYXElfpfTWlLs
         /KbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        fh=ONFyWNqcXdp028Su7bKyygHC66A32vPy3tJn1i+RRwA=;
        b=H61Ne1ZYhNmdUqvIl0VFK0vyo2FMli+eZH9LoWRZQyzCETQqzpn+IPuf4XTzy/2EhS
         VPncCXqiED8uTkBLDVDRHFOZuYmk1NPM03YvCBAMLEAUAWJY/bkoQt7P/tt+k4sJqA6k
         nb/1BTh9BsPuk2CTysh8aqo6+etW9YexMTqgL/QYKlotTTbuhTDz3wftEExAbqbOITER
         eit9caw8iMSXzASIGuK33HGsB1lNVuJqy9Vra3SQ5CHRsjCbqHe09P/lIvdvoYjgwnoV
         EYqqRDhFonJC/juIPu1aQWfGg+ixmglj8civHhhw7zB3qshbcliJHkVv4zAl+jvGcOVA
         aMJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226889; x=1797831689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=Kw8AtCu2/pIItlz8RbBBVtMh4puyvwFBROkoq1cm8tJX1j3NN4RUHT3v3uQ1tOTj9y
         Bk2nxj5sMZDc7vsp8nd+d9AgYn8S1OIbwOc5QfYEXs3zRTbm9NnOFZEytdBWgdsltH/f
         PU0ZxC0OfaPHWT5UQkD0F+caIHzx2tbVw9U5r+v4G4YT+j1U2tinsNjzxsMd9ZBxJovz
         QuwZ7hLgG2YftMA1bqkHrTv1JjsbsDVydXvbUb8SOEg6lpD6Mtb+0PP7FjMBEFeulz3o
         4B6429+GrCOKGCLXJln1s4uMxti15SgHKSZGuIQ80lPxOWjjOszrU11YW2rKK3bwHUgE
         +aEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226889; x=1797831689;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=u/hiThrVVoj2+2sBKjHzUeKrtHQwCpXIxTk2a7xRCbSn3c7gMxexvn3ipBQWtYj8C9
         AbDJF8vbZknd6ZfyCHJu4B7WPu5vgvuEBmGxiEYIj9+leq44YscPPSJSyGQIuk3FMiw2
         DvilVUfvYhUbh6sTKSPcWuE934/E+v3SUyfWr2dw2BjmIShn1EEqn4iWL4dCXJxlswTf
         RRsqfbUmrnXDFdv3vlnS6AbseMyIVKzM++ClSwFlFKF32v+RoAgZlaVJZs3R73CvR4UZ
         Wj5CIFpVm0vZfL51ihOz5/1Ek0jLS9EaRTrR1WxcUITFty8TGb2cnjbOSWtmrtVxVfVz
         PlEQ==
X-Gm-Message-State: APuU4Z9LZlCWvy9t0XwOA4Pkh0MPVa6FJNMIxrsiKrYXl8/8MHc9YYLQ
	XQ8uJOhUVx9YiTov/wR17R33eHhimiJAYB1d0l03DdXf/IJ3Oa7p/y/Mw0Nsdi/RNLoxfsOjKBz
	FPy1t6NhDacgDY7p/JzR2LdSBR4/nA8JtATHuYqHkKg==
X-Gm-Gg: AZFdTZcDoh3b3PFBpLBJakXEwJrqLE/hdbUPcGP95hiNShqSudpjUbkxuF5v0MJfOxf
	uk3KgwiWc6QArzgtc8cYGPsnJlL/aOY2/6ymt6KmHyWvuZ75B00wmyVMxQVSwD5QtK3rj+O99m2
	2ZVQugheHvAmYIY9nkQX8746IGs+qOkPaowF+t52xn2zt5CEy8xL9G8axUho6h9zh76gOOmRIK/
	9ZFoasgr+CzIiD30/bznFBJnH8fHIPpiqqIir5165tErQMYp59pcsQsqWUTnrvQb1gd7HGQJjN5
	3Ve4UOs2NrLfOm8kg24mE1JJfLGFsWhG5hiFC/Z8ZtPLHJUlNG+vTHR60tTCU+XLD6tIvhhVu8j
	+sjsvsV4gJ+i2LDChSa23Z1H0KfCLFxYGfnj3KG4ZKyoJq2R4vwY5NGcWJSI5AsLItXBDd64Gy/
	jlT/3ScIA=
X-Received: by 2002:a05:701b:4187:10b0:1b6:15cc:b7ef with SMTP id
 a92af1059eb24-1b62532c05amr4351287c88.25.1797226889449; Sun, 13 Dec 2026
 21:41:29 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:41:28 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:41:28 -0600
X-Gm-Features: Aa3M54qaEKuYCfDUa5eL-NKTLckA9ZOIjGekuop_ZnGeyKoslF0Z5Ax6iuydGr4
Message-ID: <CA+TLk-4W+GznSHwrKKRXvQ-U8rqax290BCoJ=Qa7WwuykbTvpA@mail.gmail.com>
Subject: perf/core: PERF_SAMPLE_RAW can overflow the 16-bit perf_event_header.size
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Content-Type: text/plain; charset="UTF-8"

Hi,

struct perf_event_header.size is a 16-bit field. perf_prepare_sample()
adds the PERF_SAMPLE_RAW payload size to it without checking the
remaining space, while PERF_SAMPLE_STACK_USER and PERF_SAMPLE_AUX
explicitly clamp to U16_MAX.

bpf_perf_event_output() passes an arbitrary size from the BPF program
to perf_prepare_sample(). The generic helper path has no
PERF_MAX_TRACE_SIZE check; tracepoint raw output does have that check
(8192), so the BPF helper bypasses it. The verifier bounds the size by
the referenced memory, which can exceed 64 KB.

Reproduced on Linux 5.15.0-198 x86_64, root with CAP_BPF/CAP_PERFMON:

1. BPF_MAP_TYPE_ARRAY with a 70,000-byte value.
2. PERF_TYPE_SOFTWARE/PERF_COUNT_SW_BPF_OUTPUT event with
   sample_type = PERF_SAMPLE_RAW.
3. Socket-filter program calls
   bpf_perf_event_output(ctx, perf_map, BPF_F_CURRENT_CPU,
                         map_value, 70000).
4. Loopback UDP packet triggers the filter.

Observed:

    raw_size=70000 data_head=4480 data_offset=4096
    header.type=9 header.misc=1 header.size=4480
    expected raw payload=70000; header.size is smaller

header.size=4480 is 8 + header_size + (70000 mod 65536), and
data_head=4480 shows that perf_output_begin() reserved only the
wrapped length while perf_output_sample() wrote the full 70,000-byte
payload. Userspace parsers then desync and may skip or corrupt
subsequent records.

The page-masked __output_copy() keeps the write inside the ring data
pages, so this is not a kernel out-of-bounds write. The trigger is
local and requires BPF/perf privileges; it is a correctness/DoS issue
for the BPF program's own consumer, not a remote or unprivileged
vulnerability.

Options:

A. In perf_prepare_sample(), clamp or drop oversized RAW samples the
   same way AUX is handled, and mark the record.
B. In bpf_perf_event_output(), reject size > PERF_MAX_TRACE_SIZE (or a
   dedicated PERF_MAX_RAW_SIZE that fits the 16-bit header budget).
   This restricts the existing BPF output API, so it needs discussion.
C. Add a final header->size <= U16_MAX check in perf_prepare_sample()
   as defense in depth.

I can test a patch on the 5.15 setup above. I used AI assistance to
identify this issue; the numbers above are from the runtime harness.
I am not subscribed to the lists, so please Cc me on replies.

Thanks,
Hanyang Zhou
