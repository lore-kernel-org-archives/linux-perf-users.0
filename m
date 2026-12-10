Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881906;
	b=bCFnt2KVNWimDpAQaTvXdrojPGUNJBP1nskxmpqKaRuHNWpkz+xL+PRUe9E7R/kKJM8p
	 FKssJlCNbKTuIXhX+Aq4BqbiOqVyPdxh6GXd5cb1BaVJoggffMp16QNNbo1Euzklx0N3J
	 +GuZ6B7NWisdD+rw1qX52B0SPIB06tDfyv3JoDQlD8O8rM6yiK9uvZ+jbCUUvg6g7Vv9/
	 aghoDPoVqeeizoo4pnUO7Oqu0dIBUSwMBrgm4qq57YE+DBMEJWlKknl2n8+FsDTa3fNBo
	 fGiNfD+mlvW0Y26qzcvCfIv0siDWuD4F3sVa56gadwNl5e/9TKf14aW6l/rEYF2UbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
	b=Pw9B1lcqwzZ3uR5qSDWn0MK0lU+DnhEOKfodHr1kWl35c5fJBcdghMEWubhaFEcU1Pe0
	 n03YqGYS43+8SvVB39I9fWqX/f/aPE7+Esr6C4J5sOT75Mac03iG4lpOs+IBeO5Nera70
	 hRT2M8vfSzi46J1A6C9GG+jIxCQtZ6YfPfvOAxgUYIMURkKK347bpxnKUOiT4D9VzXp2F
	 FBSRO84erWwqDRaTHSRcUPT3qxyTsPpsUuXTZHeNpcjCuKNsCOFpSGWDgCTSdOEtfDT3w
	 MKgIYDgdCFxNnOSBT/U2MqaeJeyx2PDFkq0J7oyaKBTZh8KkoyrZgt3OlwAU0h+NBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95D5606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=DUjDrtl6
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so992172b3a.2
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 21:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796881905; x=1797486705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=DUjDrtl6Kzu1DzEez+8GZ2ddInsl0J5QRJ+F0i4qvbfvxyN06AZBwVO6KHMjuJCQy1
         GFl4E7qvatdiLu7ovbc0t6R3TUCDqIB4v+s9V8psnUc4NTmXvY4pbJdew/6aXKvAooC1
         qJE4AHvDGoZ3Cagv9e+dLnQ8h6WVZKjG6uF44TEOomLzaqnON9bP9KIBFXryKf6DvWnu
         4vvTnIffNN0XWH5JBEDTTfFKqo+r1eoLzZ9NQri+QG2yFsCTL9SGgPSgWiJw14vEiNys
         uGJ6DVTcWo4la5ClYRT6JOX7d04jb+rWxqjZ8CnAtUfdibJGg+TyCaLcsFc5HlTlnIm1
         TReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881905; x=1797486705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ8uknUV8jQRiynfpn1eZnOoK0t9ZqRa0QXs/OVGm3c=;
        b=1xqwssJxtkUiUE1h7hnl50RvAl7oXcrZl9zeMBQ+v+WuR7+ubamOqTuUUXV0ewNxPh
         7X1f0nfZJDBMTT2/+03n6Y5auu9NDIVlEl6sFI6P6q7eU5gP/XY8whldOa1Xr8BNANq3
         g5+4XtPt5UzUCe/G9wH6UNSxZZIMB7eaQXRTP4+FNP4/IeUJ1W/ysILnS8nanRpO5PM0
         Adyb8lGfNbEpz77fg3fKLN957kP125UJTLc4grm9ocMbLMshXGmInWl7H3iJozNp0xhk
         sp2ZV683Fzt8az550MdIDH66uImKLD0pmRb7KimmpQw2iL9Gszgvi3wYpC8aGnv8fj3t
         I3Vg==
X-Forwarded-Encrypted: i=1; AL+hErElX1H1sLFp8evyzFo/LAjeSRZOSGFM+tBmf+ROv/oLoZlATReaWjZTlrGC/ZC9EUw34YQ656Pvmp2Yex+0C6yv@vger.kernel.org
X-Gm-Message-State: AB4q+uF8MacFVMy8Yo3DMBqKOdmIPWy4PPFMSNB+IPaaw5MKqL7ayBQS
	nNmv+ypNvWvTkr9iXTF41GcsJF1Kq/w6W1W9Rfkp/LRbcjGdbMWjQhdbyncE6iFfTTQ=
X-Gm-Gg: AZFdTZfPFzg3R7SlviFmshqWRKH6bpQFDR8x0/K9ywU8mPOpXWoSrni08SgDDjyyfca
	OpvqmhZPQS3C5DKZ5qLteV49n0WMPa/hkdEBhTbdM1KyH9ymbmvfLt6dcyVrG2vN7pI7r+o7CLp
	knO7oshw9a/Q/Yz5fOGuw1rbhNfBcEfEIkHrNnZRiBWJXAMS3KKs4m1gTZHhArc/crfOguEd7sX
	9HXuN+Ud4WpY2YXBzsiXKyyUnTbUKLDe5xsjGblqjCPlLtuRYJ1aim6U/T3pYHSy0c8uTMLVtIY
	ouhT8VIFkWeWM2nDHl+jZhVvtwwUlWd4gsWGjNGt2bpdtML+qiNDbQzhaxFoXdlMKI9XxAyeZr9
	/3Ds4a5qU/2XkPQOzFDhKY+nRuE38yv0I4oH88zQZVgNE7UOJGGsT6yPa8RZ5459WMkfkuhS9Y3
	O9/dUvfeVvMKEosyeR4XqUKc9s2Po7aJO1U+5qn2b42RJqPkT+j8Ce5To/Fr2SP4q7Fv5rJWPOr
	y0fJLp7s93/cB2SJ4yCrTJnW5gpompeN0tasZVJgCJbg81vBK9/TcG8qAGIzz8EdtizegtDqa7X
	kt71tRxO8DCa/JscaX7MThXipkiK1ZE0ZInmHQPgx131Wln5zJTFnLra8worKMPVUV0=
X-Received: by 2002:a05:6a00:1741:b0:8e1:d974:cd9c with SMTP id d2e1a72fcca58-8e4fc477376mr4900334b3a.44.1796881905010;
        Wed, 09 Dec 2026 21:51:45 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.242])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm2724772b3a.5.2026.12.09.21.51.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:51:42 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: atish.patra@linux.dev,
	anup@brainfault.org,
	will@kernel.org,
	mark.rutland@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	thecharlesjenkins@gmail.com,
	linux-riscv@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 13:50:41 +0800
Message-Id: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

After unbinding the riscv-pmu-sbi driver and attempting to bind it again
through sysfs, a subsequent perf_event_open() dereferences NULL in
pmu_sbi_ctr_get_width().

The built-in driver initializes a single PMU at boot and has no remove
callback. Unbinding therefore leaves the original PMU registered.
Rebinding fails with -EEXIST, and the probe failure path frees and clears
the global pmu_ctr_list still used by the original PMU.

CPU PMU drivers generally do not need manual binding or unbinding. Set
suppress_bind_attrs to disable these sysfs interfaces.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Cc: stable@vger.kernel.org
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 1 +
 1 file changed, 1 insertion(+)

--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1587,6 +1587,7 @@
 	.probe		= pmu_sbi_device_probe,
 	.driver		= {
 		.name	= RISCV_PMU_SBI_PDEV_NAME,
+		.suppress_bind_attrs = true,
 	},
 };
 
