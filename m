Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369439;
	b=GJdYHFf0qhLqoeCZqOSyLeanyiUtiXcmYDw29b8wweWW80a0/qzpZgFxUoMHyHkymaRf
	 L767CVDlUeNMG0QFp9XK4jLUXS0+ddD2PzFVc5ZpoMhy73MyW6To4/NKD19tEBFS40xLJ
	 +pmWaywzot9JIIF3eBPlI7LoXx2udvIpdx1ESi441FLujlkj+5VNoJheYzlCDyJuiBu7/
	 n0L7bZiXnHbcd7OGOLGk6qO/prkLE3SI33FASeFTAmAHXIb64ZCugFAG/UIAZKJ0lZGZb
	 pApC8YYktUhV/Cz3MueiAeUXLS7om3jCCQynwO1nz/PmWdE293JoICTUur/x/vI4fpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=;
	b=GrZaQ6KcW47Bu1YVyejhoSZN8GZfsZSGlFA5XvEkXnprYsy0kpFiCn29sLdoyl5lnUND
	 2/y2stCKJnnPcI5OBnCRam+QS2asgGOfQkLBDazGFpUy3YjnWdSNYvGazp+pyGX5UKp+3
	 gYR6aUQ/BdBnaQTC12X3qOooQGUJbkqzIgQvGF/cL6nrrZoN5G9sgJMOX5T/56BtJS+hV
	 fgtzVeiYMswL+hwmEc/0KvdChq8sMBbC4fxVTNRcN366zBY7OpvHnmQBIwH/WtqED0/uV
	 wC0MIDT0VFM99jH1e7COCKK1aQhGtZpDW0agnJa5GUyTwgou7SJbcdD748cI9qh6VEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n37SOX5o;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D015606A31F
	for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 11:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D015606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n37SOX5o
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so6941550eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 03:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369438; x=1798974238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=;
        b=n37SOX5omASJGAQQfSnfwO2C8I/CkbCzMjrKxNBsR6majiAFtKBODlu5Aippc1veuH
         Vcvfoja9DRLVjQCcDtSMNZsPsnv6xxUweYsVFRNUaaQ+XZ3bKAFeQDgGTgiKaNcx0d5B
         CHHoT/PhQFVwBADoEFM/2dZjrRfO6Yz00Y3Y8+7CLymbymwR4vMK1WmhkFpSeLjHOIRv
         HDemqNd+P1ZwqFISY4JztLAPwEL9PmZiseheAe89AZOv245gNVDbSly8LzN/40mylIcj
         8qP6Mxtx71atK4Nk1kMlSBE/6s8PcLpTu8EDlGVjyjfyKZ0F7quEu3OsQLz+W9PAegto
         CQHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369438; x=1798974238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8OZ6L5krR90jdDe0Rioazt7mPXW8qaDNYL/k3LQDvI=;
        b=KR4tNr+u8m2apvjtsre0lYo314ai7u6z/NLCz6X39Ls7S3luwIEYU6IiHpnxZAHa5w
         phQOWVVjBf7hSjjsxx05ikAJCElkIqLJPzRovsXCsGFH+jKrlwHHgC/eUKu/BEsrZkIN
         aFu3NVBo2Z88B1HMs1KzDKycheLLWkcRFJVI0VNSFPd4CJOsKw5O5C04xyToaqZQnO7L
         gxipjs6wnbRH5TrI8pESWadxklNUHKFvNB+mC2tKKPmJI/XnQr+HsHJaad5RtltbERkL
         Kn4bFHcfW0qkr93jHNuRTAp886mQmqr40FP/aY/3i9TDsy6wVCdiqFCo97bGbFzUmoiI
         GXhg==
X-Forwarded-Encrypted: i=1; AL+hErHcoLxuV8Tnmn22uNd84R/ysy3bXnnf1w8vLTy2jF58kvdMBl6VrqaCjoIjrs0dRcwK1NfBA0mEk57vCe9q/F6B@vger.kernel.org
X-Gm-Message-State: AB4q+uHCSnCJOcdBCNLMaheoI40wcxiyYB0HD3aaP/gk8WE9rXwSUhF3
	aGqfX7to4kWi+ftgFwFnZrq7hcUFAzZatVgT5j4qK/6BNFyxIdiMckJY
X-Gm-Gg: AZFdTZfERYNbUQbO9/+uoV434wNj57xpJ8a/e4C5Ic9qcHP6sVaTfft4pVa5odhkdWb
	TliOHtJBkD11MnKBuQ0YBWSe0f/AQ2ZIlxpcpDhj3imKj5zkYq487lSI01csr0w/gFALWgF64Wv
	BYY9O7wJHnTT/NRUUwZrJFYvpqy47G1gefm0A5YXI3hAJU3GbmiEqTJU2x63HXIa+49pMQ2neig
	Er34io6bKf7151LDu/N/+z4ym3Dj+eBd4CizgQgSBjKrrBj7WSNdzMVVMyO383Irl5+qZuysk/v
	V8rKmXzFts3NSA3irvO1DYwEhkhBrV6N176ZAwqFQlM/HUdoy/Qbq4/4xyh5AJOModN9bi7xOeH
	YSAR5MpkboJzuadYBrocxMJTEcB6E0VKqDpR1e6Cq0Hh3HAakZ3YPwYOZEwLeHiXfHCz77HjRFc
	CHUXtH1k8md3Fq0uFKYJoK68dxARTNiWYMa6tdsLooKyEHOs1rRO1fZuM8NOYZ6FvvWdPB5ytE1
	jG/01FTBsoYMafVhMcLO+pBkxoHzx0koiApkMLoy4B28a2ylluzzcnqAYUY6oPBq8VPm2+QRmbA
	ZGag5DrfwJGyplVbClofjmI0TrUQLHDu9W8/r13Ur+fp5u2bUuB4FMWbb2K9X7assoqnComJNJA
	uEEZiOSjpGu8rxmJPakk0W3RsnGhzBQQkOQpYYI9k7ja4uil6YJJIcqaCc4W3ijiKnh4=
X-Received: by 2002:a05:693c:88c6:20b0:38d:3263:e359 with SMTP id 5a478bee46e88-38d3263e682mr6262728eec.29.1798369438227;
        Sun, 27 Dec 2026 03:03:58 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32258159eec.11.2026.12.27.03.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:03:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Haris Okanovic <harisokn@amazon.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	"Mark Rutland" <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Ingo Molnar" <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] perf/core: Allow userspace to select a device PMU's CPU
Date: Sun, 27 Dec 2026 19:03:47 +0800
Message-ID: <20261227110348.3336895-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209204223.2830795-3-harisokn@amazon.com>
References: 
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

On Wed, 9 Dec 2026 14:42:22 -0600 Haris Okanovic <harisokn@amazon.com> wrote:

> perf core picks the CPU a "device" PMU (PERF_PMU_SCOPE_DEVICE) is
> counted on when the PMU registers, and perf_try_init_event() then binds
> every event to it. That choice is only revisited on CPU hotplug and
> there is no way for users to set it explicitly, so in practice the PMU
> stays wherever it was first placed.
> 
> All of the PMU's recurring work therefore lands on one CPU. This is
> problematic on systems which reserve particular CPUs for latency
> sensitive work or confine background activity to a chosen set of
> housekeeping CPUs.
> 
> Make the 'cpumask' attribute writable for device scope, allowing users
> to rebind PMU devices outside of hotplug by writing an arbitrary CPU
> set. The same migration rules apply: user chosen CPU sets must contain
> an online CPU that's accepted by the PMU driver's filter. Writes fail
> with -ENODEV when none of the given CPUs satisfy these constraints.
> 
> The attribute expresses a preference rather than a guarantee. Hotplug
> may still move the PMU, e.g. when the user chosen CPU is offlined.
> 
> Signed-off-by: Haris Okanovic <harisokn@amazon.com>
> ---
>  kernel/events/core.c | 68 ++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 65 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index cd39c8e48f64e..ce89e7a175681 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -19,6 +19,7 @@
>  #include <linux/hash.h>
>  #include <linux/tick.h>
>  #include <linux/sysfs.h>
> +#include <linux/delay.h>
>  #include <linux/dcache.h>
>  #include <linux/percpu.h>
>  #include <linux/ptrace.h>
> @@ -48,6 +49,7 @@
>  #include <linux/parser.h>
>  #include <linux/sched/clock.h>
>  #include <linux/sched/mm.h>
> +#include <linux/sched/signal.h>
>  #include <linux/proc_ns.h>
>  #include <linux/mount.h>
>  #include <linux/min_heap.h>
> @@ -12982,7 +12984,60 @@ static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
>  	return 0;
>  }
>  
> -static DEVICE_ATTR_RO(cpumask);
> +/*
> + * Move a device PMU to one of the CPUs written here. The PMU gets the final
> + * say: the write fails if it cannot be counted on any of them.
> + */
> +static ssize_t cpumask_store(struct device *dev, struct device_attribute *attr,
> +			     const char *buf, size_t count)
> +{
> +	struct pmu *pmu = dev_get_drvdata(dev);
> +	cpumask_var_t requested;
> +	ssize_t ret;
> +
> +	if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
> +		return -EOPNOTSUPP;
> +
> +	if (!zalloc_cpumask_var(&requested, GFP_KERNEL))
> +		return -ENOMEM;
> +
> +	ret = cpulist_parse(buf, requested);
> +	if (ret)
> +		goto out;
> +
> +	/*
> +	 * Never wait for pmus_lock here: this write holds the attribute's
> +	 * kernfs active reference while perf_pmu_register() holds pmus_lock
> +	 * across pmu_dev_alloc(). Drop the reference and retry.
> +	 */
> +	if (!mutex_trylock(&pmus_lock)) {
> +		usleep_range(5000, 10000); /* avoid busy looping */
> +		ret = restart_syscall();
> +		goto out;
> +	}
> +
> +	/*
> +	 * The PMU may have been unregistered, or have failed to register,
> +	 * since this attribute was opened. Nor is there any point in moving
> +	 * one while the system is shutting down.
> +	 */
> +	if (READ_ONCE(perf_shutting_down) ||
> +	    idr_find(&pmu_idr, pmu->type) != pmu)
> +		ret = -ENODEV;
> +	else
> +		ret = perf_pmu_set_cpu(pmu, requested);


Doesn't this undo PERF_EVENT_IOC_DISABLE?

__perf_pmu_remove() picks up disabled events too, and
__perf_pmu_install_event() sets them to INACTIVE even if they
were already OFF before the migration.

This can already happen on hotplug. Can we fix it separately
before making cpumask writable?


> +
> +	mutex_unlock(&pmus_lock);
> +
> +	if (!ret)
> +		ret = count;
> +out:
> +	free_cpumask_var(requested);
> +
> +	return ret;
> +}
> +
> +static DEVICE_ATTR_RW(cpumask);
>  
>  static struct attribute *pmu_dev_attrs[] = {
>  	&dev_attr_type.attr,
> @@ -13001,8 +13056,15 @@ static umode_t pmu_dev_is_visible(struct kobject *kobj, struct attribute *a, int
>  		return 0;
>  
>  	/* cpumask */
> -	if (n == 3 && pmu->scope == PERF_PMU_SCOPE_NONE)
> -		return 0;
> +	if (n == 3) {
> +		/* Writable; the core picks the CPU. See cpumask_store(). */
> +		if (pmu->scope == PERF_PMU_SCOPE_DEVICE)
> +			return a->mode;
> +		if (pmu->scope == PERF_PMU_SCOPE_NONE)
> +			return 0;
> +		/* A scope cpumask follows the CPU topology; read-only. */
> +		return 0444;
> +	}
>  
>  	return a->mode;
>  }
> -- 
> Haris Okanovic
> AWS Graviton
> 
> 

