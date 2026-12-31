Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732279;
	b=1wCIurr3soCqNSq7lCHEYbhlIOPuciGHGoHtQOiAL6APsQ7SoEixs77InFlpJoG/Fg8v
	 ta47RCA3XQwOlzFqUeYcr5T3+1BYdp+J48cjSJuHxLCmXk11s1jejNjHktA4mDUiNWC03
	 NZtCmO3bcLX1igg4mianGvEkl/WJRwWaE5XhZ+aby7VBWlM4WW30KKB0i9zNnVgNELv7p
	 CXI9P8yarCyqlkZZuNwKrvHtJVee8BLi4jVQH+vjyS4rqqYSoQmgFqIvJobnMb232mEBm
	 IPfxAluZqoW6sPJv9QpypGSMDhUyak8lH3KICwQP6sVGlDVIFxkMHRKM05Mj7JtXQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
	b=H9zwTEFbt/uoq2hpKafYGVTogpSfAUEjUktCGnZySXsqUmkNKOSVdHXdgIaxeYnsTCjY
	 3EiS/GnY6c8vLBkW09dcyZgEofvgdgwKxcGE0z5iGoZLl494NhTUyLyOCYBE+AxiH4VvG
	 3F6jTKT/pBFZ3zlh+cZCV+99TjFcNyhRjUJhlffPOlKH2id7ts5DogoYdO7q/LMHtI+wd
	 R/TmV2aJbKodCsCsBPuupVhpaRQKUuhqwdLbdB92kw+0srK6x54DPSd+DpcFFKw/IsoNH
	 3wXn9hbesurB2nBEbdWRkQisTZ+jA9co3Kvbfheo3jart6qQUbTVLxJ3L+YaZj9cZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLqyw+f5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E349B606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 15:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E349B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLqyw+f5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f1540b4945so3048335f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 07:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798732277; x=1799337077; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
        b=rLqyw+f5NYyGiX0CYX9DYt6DleOrifb0ZHuzN1REUa25PR7VHRGUDnKrBgeLcHU/Rq
         zuEyr8PhWnQPjjf17zqlO6vjv0UN+NdnfGdYw4FoLbZAABZSLIO+3qwlJ2I5EzJ1Cdi6
         N9OOea4Jrcksa1sK7ADskthoH5GCzp4VtMhB6KUBGof3gFVOiTiEujyRIh7CmDgD3EZY
         hWiFAoyrmlPa+FxleE/Dhj/9j5THiFnpbhiaML6Lh9MYBgDjKPfGXvOkPKia+v0k8ZLo
         wXATDbPcaOVkRxy6nuBiAyk29XTROYct0aX6enaKEe5VIwZlPkr3f8DFSsXkoZAPKvVd
         vgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732277; x=1799337077;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
        b=ILdoIQVRxoNE+1govOtOehV2XVwjcC5q6SBssp5sPI5kMxpGRZtHPmM+HtMwxLagPq
         RhoLy1+tj9RBiIZg9DY8ZuehmTrS45emTm2meOXv2F5VTNPrd3BH6m2iYMhXZ8YXLMfG
         VA2ZrBaG3GhF7peSgd6yjfRf+xNvH6u3gFzRfzZGvP4OP/vsR0Tzvb36uZUkDxMj80t9
         OK07KVzVNXEEIp97MLjk+LEXBK2tdc4MctW6AVK8L1GDdYUFcBGYCHy+K5GQgNaFM595
         idmcjG/OWduYvX+wn/AVkynXKhLd4o2VEzjufztj1NzSzxKkbfuayfvX41adhcJ4KPhz
         BH6Q==
X-Forwarded-Encrypted: i=1; AL+hErE8/kFIGjMs7gapT/pLL7ezfdTTOOgxjunEmPEmChFyyAvYYzlWa8COX3g+xzUZRaDAetWVIZZoCTQ0eCsfFUSV@vger.kernel.org
X-Gm-Message-State: AB4q+uGYez7jCJB2xAQh+txYjbqKN9YJggerbUUwjmXsAJjS04yaDvuF
	Z6++6JCoxlCUe5C8gUM5XVDNaz4Qvyuiag8jQw98fRrr1BCvEvqaXSU=
X-Gm-Gg: AZFdTZdg+X7s1ZJE5t5xWPUFDjrwuJY++hDN02Lm1/EQetoBXuChO+Q6VM2jVjgVUdG
	9Wb0u/GHqW/eRdb6twmf+MPS8hAmfNN7HheN7DYCyPMr2X5j8LpNg1VdqFqWVPSVjUZ7vUQ9of1
	hAnTUdKw1G7ERAf/SsKXyrXxQkHggP0eSD27ubaHJ6xBvl9YFafPs7OcEhxb98eS248BURYnRtM
	GkBY9yf1KieGt1Cx/Va/w2kmeDgwH82UXqacBZEyRtb3kKwAey2GR/B7pkVp4LY2M/i8PabzZbg
	yiql8g9zPH3S6uynemLwPzy9dgBBrKPNTcJT1ET4hNQWVEUvUUQ9XRGjfHtsCh5J3tQYH62iDXA
	aAS5Ax5XLiksaz1xpbaAoE1+NcpQT2TagE0q2VXthYwNNxmB2NBlJBvC9+m26ABnijz35x71tjH
	we70VZvzR1JN7pxPzUuDVaARceNy2NWrN4nEJW2oqSSWbcpgZ8RNGLp/ianz4aa6rQ7t0qtgnNZ
	oYyM1U6l/UDDNObeTTkiFjm3tkyV+3PkUqdcYVrk9UOckPQz2s9ZNwvdN/7HjajXBYlSOXLZW/c
	fDmbjavIt+eXAFSCDTqUulAvEc2PgbcM0lXfhucsXm6XkpgMOEy/QM5i2YwQhkjg3+UArYov2TH
	FzU7MtawLu3jtLJ1TL0zthRBp7CrThssP1RZvkmcKLqE=
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr30345004f8f.50.1798732277272;
        Thu, 31 Dec 2026 07:51:17 -0800 (PST)
Received: from osgroupL.lan ([148.252.145.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm77601534f8f.9.2026.12.31.07.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:51:16 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:13 +0000
From: Jules Irenge <jbi.octave@gmail.com>
To: peterz@infradead.org
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com,
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com,
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
	hpa@zytor.com, x86@kernel.org, dave.hansen@linux.intel.com,
	bp@alien8.de, tglx@kernel.org, james.clark@linaro.org
Subject: [PATCH] perf/x86/core: Replace snprintf() to sysfs_emit()
Message-ID: <azZ58R0BpO0bAAg4@osgroupL.lan>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Coccinelle reports a wartning

WARNING: please use sysfs_emit or sysfs_emit_at

Following the advice on kernel documentation
https://www.kernel.org/doc/html/latest/filesystems/sysfs.html
For show(device *...) functions, only use sysfs_emit() or sysfs_emit_at()
especially when formatting the value to be returned to user space.

Replace snprintf() with sysfs_emit()

Signed-off-by: Jules Irenge <jbi.octave@gmail.com>
---
 arch/x86/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index ab1638a09ce4..20fb2c8862b6 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -3185,7 +3185,7 @@ static ssize_t max_precise_show(struct device *cdev,
 {
 	struct pmu *pmu = dev_get_drvdata(cdev);
 
-	return snprintf(buf, PAGE_SIZE, "%d\n", x86_pmu_max_precise(pmu));
+	return sysfs_emit(buf, "%d\n", x86_pmu_max_precise(pmu));
 }
 
 static DEVICE_ATTR_RO(max_precise);
-- 
2.56.1

