Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196323;
	b=i1QJiWDTdq1K3xUWM8qvjJrjmJxAMcS4xhfR6oNnKBrF7RZZN0bStT7+wTnkFMTnSpXF
	 /yjZXWszEJHx+9nAl58IKOEm9WY1qCrgEBcgLioxQv3mVD6Gkrmt3juJyLF69ouUYK/Dq
	 C5U8XBmWWjx/ysVMrzzdhKNw4/45flDAB6j4kIW4ZUkqNwe1zyNcMzZRHkGtuGNmc8Omf
	 5BcSB0JJEo3+PylezjipDYvzwRNgYgulW6ZkLSJPpW6a4Dt84yZvBAzJHBcLqFAGEHgo3
	 c5IPa849x+ZiC+FsJf/iGz3D9nB3SQyEYFHFldwm7ghnAbt6aM8QhtCJnETIH34GXRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WplzPlVduUNQJ5s1uhawlCQjcqbVnB7WKU5vC1OwuAw=;
	b=2Yb0De6kyf1sZ5xP+p5SKOGCYMHI4aDgJXUZ2/boIEv1+l5VPvr6uZRz7GjDwBbZyfRx
	 +aTnVtftXhbBdhPclenSXP/tHAMty+GzTtiS3l0WXrxnHP6IKCVMMq10QviDTqv/ZWpbr
	 QwUbwdVu3YnEpirbyXgy4/n4RJa4yCMra/a+krhiF6PiFUtPD3BDZcKeipmbWHezCGUaJ
	 qKKbpY+5v+9X5Xf1rXqHjKTNNJoJ680aSH8C/hAXu10cjB6B/dz9YYE2QiIUAhp0kdwQV
	 kRxNIv8NkM1drZqL28nIQnKZ0wu7SgXM/rZGtRgmExhySry47A8L76VWMYmexhS4wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/qNk3tM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23CD606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 07:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/qNk3tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D451F000C1;
	Wed,  2 Dec 2026 07:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196323;
	bh=WplzPlVduUNQJ5s1uhawlCQjcqbVnB7WKU5vC1OwuAw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I/qNk3tMnjuIgNbCrgaI9f0tCt3r6IAV3j6QCfuw1ou4Ktpa7mj3ZVcI28gQgTBH1
	 eEXKYCMCFcxDMstdrKIRxcTViLA6oEFTv3HlJ8SFtFNML8ilW38zCB9Ennmi9vlKT+
	 QBQUyQgNb7OCWjX4ZTsYX8TZfJ2LW6ceqIncNDTqNORtwr/j86uB9wHdyJIb5xoo9K
	 2fGdOoEZMkk0Zl/RAd7Fi0UvzGsuXkCPb96gOFSIKo54fkjy2w7maZNLk2Cn/P1elO
	 Ogtdmgw74THpGQe7VsDjRTdC73nbluWZZpJluYDsHxOiIev0r/6t6T2qiVPW6Cikw4
	 2MocRpBeOf4lg==
Message-ID: <sashiko-outbox-245062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 04/10] drivers: firmware: add riscv SSE support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202070003.42491-16-zhangzhanpeng.jasper@bytedance.com>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-16-zhangzhanpeng.jasper@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:25:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] firmware: riscv_sbi_sse: sse_event_cleanup() leaks retained SSE
  events
- [High] firmware: riscv_sbi_sse: sse_cpu_teardown() mishandles CPU-up
  rollback
- [High] firmware: riscv_sbi_sse: sse_pm_notifier() unmasks SSE on
  unready/dying CPUs
- [High] firmware: riscv_sbi_sse: missing IRQ/teardown sync in
  sse_event_*_local()
- [Medium] firmware: riscv_sbi_sse: broken rollback in
  sse_event_set_target_cpu_nolock()
- [Medium] firmware: riscv_sbi_sse: sse_reboot_notifier() races with CPU
  hotplug
- [Medium] firmware: riscv_sbi_sse: missing hart and CPU bounds check in
  sse_event_register()
- [Medium] firmware: riscv_sbi_sse: sse_event_setup_all_cpus() can
  return -EOPNOTSUPP with enabled state
--

commit 21297c4ce7a4baabbefef62919213248bc5ce15c
Author: Cl=C3=A9ment L=C3=A9ger <cleger@rivosinc.com>

drivers: firmware: add riscv SSE support

This commit adds a firmware driver interface for RISC-V Supervisor Software
Events (SSE), allowing kernel clients to register, enable, disable, migrate,
and unregister global and per-CPU SSE events across CPU hotplug, power
management, and reboot transitions.

> diff --git a/drivers/firmware/riscv/riscv_sbi_sse.c b/drivers/firmware/ri=
scv/riscv_sbi_sse.c
> new file mode 100644
> index 0000000000000..0cb738bab6c39
> --- /dev/null
> +++ b/drivers/firmware/riscv/riscv_sbi_sse.c
[ ... ]
> +static int sse_sbi_event_func(struct sse_event *event, unsigned long fun=
c)
> +{
> +	struct sbiret ret;
> +	u32 evt =3D event->evt_id;
> +	struct sse_registered_event *reg_evt =3D sse_get_reg_evt(event);
> +
> +	ret =3D sbi_ecall(SBI_EXT_SSE, func, evt, 0, 0, 0, 0, 0);
> +	if (ret.error) {
> +		pr_warn("Failed to execute func %lx, event %x, error %ld\n",
> +			func, evt, ret.error);
> +		return sse_err_map_linux_errno(ret.error);
> +	}
> +
> +	if (func =3D=3D SBI_SSE_EVENT_DISABLE)
> +		reg_evt->is_enabled =3D false;
> +	else if (func =3D=3D SBI_SSE_EVENT_ENABLE)
> +		reg_evt->is_enabled =3D true;
> +
> +	return 0;
> +}
> +
> +int sse_event_disable_local(struct sse_event *event)
> +{
> +	if (!sse_event_is_global(event->evt_id))
> +		lockdep_assert_preemption_disabled();
> +
> +	if (!sse_get_reg_evt(event)->is_enabled)
> +		return 0;
> +
> +	return sse_sbi_event_func(event, SBI_SSE_EVENT_DISABLE);
> +}
> +EXPORT_SYMBOL_GPL(sse_event_disable_local);
> +
> +int sse_event_enable_local(struct sse_event *event)
> +{
> +	struct sse_registered_event *reg_evt =3D sse_get_reg_evt(event);
> +	int ret;
> +
> +	if (!sse_event_is_global(event->evt_id))
> +		lockdep_assert_preemption_disabled();
> +
> +	rcu_read_lock();
> +	if (READ_ONCE(sse_shutting_down)) {
> +		ret =3D -ESHUTDOWN;
> +		goto out;
> +	}
> +
> +	if (!reg_evt->is_registered) {
> +		ret =3D -EINVAL;
> +		goto out;
> +	}
> +
> +	if (reg_evt->is_enabled) {
> +		ret =3D 0;
> +		goto out;
> +	}
> +
> +	ret =3D sse_sbi_event_func(event, SBI_SSE_EVENT_ENABLE);
> +out:
> +	rcu_read_unlock();
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(sse_event_enable_local);

[Severity: High]
Can an interrupt calling sse_event_disable_local() or
sse_event_enable_local() race with an in-progress local operation or
sse_teardown_event() and trigger SBI_ERR_INVALID_STATE (-EINVAL)?

sse_event_disable_local(), sse_event_enable_local(), and
sse_cpu_teardown() only disable preemption, not local interrupts, and
sse_sbi_event_func() updates reg_evt->is_enabled after sbi_ecall()
returns:

sse_cpu_teardown()
  sse_teardown_event()
    sse_event_disable_local()
      sse_sbi_event_func(..., SBI_SSE_EVENT_DISABLE)
        sbi_ecall(..., SBI_SSE_EVENT_DISABLE, ...)
        <hardirq: perf_mux_hrtimer_handler() -> pmu_sbi_sse_disable()>
          sse_event_disable_local()
            if (!reg_evt->is_enabled)  /* still true */
            sbi_ecall(..., SBI_SSE_EVENT_DISABLE, ...)  <-- returns -EINVAL

During reboot or kexec, sse_reboot_nb runs before perf is torn down, so a
perf timer interrupt can race with sse_teardown_event() and cause
SBI_SSE_EVENT_DISABLE to fail with -EINVAL, aborting teardown before
sse_sbi_unregister_event(), setting sse_teardown_failed, and panicking on
kexec.

Similarly, during normal CPU offline (when sse_shutting_down is false) or
global event migration in sse_event_set_target_cpu_nolock(), an interrupt
firing after sse_event_disable_local() while reg_evt->is_registered is
still true can re-enable the event via sse_event_enable_local() before
SBI_SSE_EVENT_UNREGISTER or SBI_SSE_EVENT_ATTR_WRITE runs, causing
firmware to reject the unregister or attribute write with -EINVAL.

Also, in sse_event_enable_local(), sse_get_reg_evt(event) calls
smp_processor_id() before lockdep_assert_preemption_disabled(), and in
sse_restore_local_events(), an aborted CPU offline restores per-CPU enable
state from event->enable_requested rather than the per-CPU state that was
active before sse_cpu_teardown() disabled it.

[ ... ]
> +static int sse_event_set_target_cpu_nolock(struct sse_event *event,
> +					   unsigned int cpu)
> +{
[ ... ]
> +	was_enabled =3D reg_evt->is_enabled;
> +	if (was_enabled) {
> +		ret =3D sse_event_disable_local(event);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret =3D sse_event_attr_set_nolock(reg_evt, SBI_SSE_ATTR_PREFERRED_HART,
> +					hart_id);
> +	if (ret =3D=3D 0)
> +		sse_global_event_update_cpu(event, cpu);
> +
> +	if (was_enabled) {
> +		int enable_ret;
> +
> +		enable_ret =3D sse_event_enable_local(event);
> +		if (enable_ret) {
> +			int rollback_ret;
> +
> +			/*
> +			 * The preferred hart was already changed. Restore both the
> +			 * firmware attribute and Linux's cached target before reporting
> +			 * the failed migration.
> +			 */
> +			rollback_ret =3D sse_event_attr_set_nolock(reg_evt,
> +								 SBI_SSE_ATTR_PREFERRED_HART,
> +								 old_hart_id);
> +			if (!rollback_ret) {
> +				sse_global_event_update_cpu(event, old_cpu);
> +				rollback_ret =3D sse_event_enable_local(event);
> +			}
> +			if (!rollback_ret)
> +				return enable_ret;
> +
> +			pr_warn("Failed to restore global event %x to CPU %u: %d\n",
> +				evt, old_cpu, rollback_ret);
> +			event->enable_requested =3D false;
> +			return enable_ret;
> +		}
> +	}
> +
> +	return ret;
> +}

[Severity: Medium]
In sse_event_set_target_cpu_nolock(), does the if (enable_ret) rollback
path run even when sse_event_attr_set_nolock() failed (ret !=3D 0) and the
preferred hart was never changed?

When ret !=3D 0 and re-enabling the event on the original hart also fails,
this path redundantly writes old_hart_id back to
SBI_SSE_ATTR_PREFERRED_HART, retries sse_event_enable_local(), and returns
enable_ret instead of the initial attribute-write error ret.

Conversely, when ret =3D=3D 0 (so sse_global_event_update_cpu() has already
updated event->cpu to cpu) and both sse_event_enable_local() and the
rollback sse_event_attr_set_nolock() fail, the function returns enable_ret
with event->cpu left set to the new cpu, causing sse_cpu_teardown() to
abort CPU offline even though the event was already moved to next_cpu and
disabled.

[ ... ]
> +void sse_event_cleanup(struct sse_event *event)
> +{
> +	guard(mutex)(&sse_mutex);
> +	guard(cpus_read_lock)();
> +
> +	if (event->cleanup_pending)
> +		return;
> +
> +	/*
> +	 * Firmware may still enter the old callback after disable or unregister
> +	 * fails. Publish a core-owned callback, then wait before the client fr=
ees
> +	 * its callback data.
> +	 */
> +	event->cleanup_pending =3D true;
> +	rcu_assign_pointer(event->handler, sse_cleanup_event_handler);
> +	synchronize_rcu();
> +}
> +EXPORT_SYMBOL_GPL(sse_event_cleanup);
> +
> +static void sse_release_cleanup_event(struct sse_event *event)
> +{
> +	if (!event->cleanup_pending || sse_event_is_registered(event))
> +		return;
> +
> +	list_del(&event->list);
> +	sse_event_free(event);
> +}

[Severity: High]
Does sse_event_cleanup() leak struct sse_event and leave its evt_id
permanently blocked on the global events list when all instances are
already unregistered or when called after a disable failure?

Per include/linux/riscv_sbi_sse.h, sse_event_cleanup() transfers a
retained event to the SSE core so the caller never accesses it again.
However, sse_event_cleanup() never calls sse_release_cleanup_event(event).
If the event is already unregistered when sse_event_cleanup() acquires
sse_mutex (for example, when sse_reboot_notifier() has already run
cpuhp_remove_state() and the client's teardown then hits -ESHUTDOWN in
sse_event_unregister(), or when the last registered CPU goes offline
between a failed sse_event_unregister() and sse_event_cleanup()),
sse_cpu_teardown() ran while event->cleanup_pending was still false, and
sse_event_cleanup() sets event->cleanup_pending =3D true without freeing the
event.

In addition, if a client calls sse_event_cleanup() after
sse_event_disable() fails without calling sse_event_unregister(),
sse_event_cleanup() does not clear event->enable_requested or tear down
the online instances that can still be disabled and unregistered.  Those
instances remain registered in firmware, keeping the event allocated and
causing future sse_event_register() calls for that evt_id to fail with
-EEXIST.

> +static int sse_event_setup_all_cpus(struct sse_event *event,
> +				    unsigned long func,
> +				    unsigned long rollback_func)
> +{
> +	struct sse_per_cpu_evt cpu_evt;
> +	int rollback_ret;
> +	int ret;
> +
> +	cpu_evt.event =3D event;
> +	atomic_set(&cpu_evt.first_error, 0);
> +	atomic_set(&cpu_evt.nonfallback_error, 0);
> +	cpumask_clear(&cpu_evt.changed);
> +	cpu_evt.func =3D func;
> +	on_each_cpu(sse_event_per_cpu_func, &cpu_evt, 1);
> +	/* IRQ fallback is safe only if every failing CPU reports unsupported. =
*/
> +	ret =3D atomic_read(&cpu_evt.nonfallback_error);
> +	if (!ret)
> +		ret =3D atomic_read(&cpu_evt.first_error);
> +	/*
> +	 * A previous attempt may already have changed some CPUs. Roll back only
> +	 * instances changed by this invocation.
> +	 */
> +	if (ret) {
> +		cpu_evt.func =3D rollback_func;
> +		atomic_set(&cpu_evt.first_error, 0);
> +		atomic_set(&cpu_evt.nonfallback_error, 0);
> +		on_each_cpu_mask(&cpu_evt.changed, sse_event_per_cpu_func, &cpu_evt, 1=
);
> +
> +		rollback_ret =3D atomic_read(&cpu_evt.nonfallback_error);
> +		if (!rollback_ret)
> +			rollback_ret =3D atomic_read(&cpu_evt.first_error);
> +
> +		/* A rollback failure leaves the firmware state uncertain. */
> +		return rollback_ret ?: ret;
> +	}
> +
> +	return 0;
> +}
[ ... ]
> +int sse_event_enable(struct sse_event *event)
> +{
> +	int ret =3D 0;
> +
> +	scoped_guard(mutex, &sse_mutex) {
> +		if (READ_ONCE(sse_shutting_down))
> +			return -ESHUTDOWN;
> +
> +		scoped_guard(cpus_read_lock) {
> +			if (sse_event_is_global(event->evt_id)) {
> +				ret =3D sse_event_enable_local(event);
> +			} else {
> +				ret =3D sse_event_setup_all_cpus(event,
> +							       SBI_SSE_EVENT_ENABLE,
> +							       SBI_SSE_EVENT_DISABLE);
> +			}
> +			event->enable_requested =3D !ret;
> +		}
> +	}
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(sse_event_enable);

[Severity: Medium]
Can sse_event_setup_all_cpus() and sse_event_enable() return -EOPNOTSUPP
while local event instances remain enabled in firmware?

If the forward pass in sse_event_setup_all_cpus() enables the event on one
CPU and fails on another (even with a non-fallback error such as -EINVAL),
and the rollback SBI_SSE_EVENT_DISABLE call then fails with
SBI_ERR_NOT_SUPPORTED (-EOPNOTSUPP), returning rollback_ret ?: ret
overwrites ret with -EOPNOTSUPP.  Similarly, if any CPU was already
enabled before sse_event_enable() was called (so it was not added to
cpu_evt.changed) and another CPU fails with -EOPNOTSUPP,
sse_event_enable() returns -EOPNOTSUPP without checking
sse_event_is_enabled(event), telling clients that IRQ fallback is safe
while firmware still has the SSE event enabled on at least one hart.

[ ... ]
> +struct sse_event *sse_event_register(u32 evt, u32 priority,
> +				     sse_event_handler_fn *handler, void *arg)
> +{
[ ... ]
> +	if (sse_event_is_global(evt)) {
> +		unsigned long preferred_hart;
> +
> +		ret =3D sse_event_attr_get_no_lock(event->global,
> +						 SBI_SSE_ATTR_PREFERRED_HART,
> +						 &preferred_hart);
> +		if (ret)
> +			return sse_register_failed(event, ret);
> +
> +		cpu =3D riscv_hartid_to_cpuid(preferred_hart);
> +		if (cpu < 0 || !cpu_online(cpu)) {
> +			cpu =3D cpumask_first(cpu_online_mask);

[Severity: Medium]
Can cpu_online(cpu) read past nr_cpu_ids when firmware reports
preferred_hart =3D=3D INVALID_HARTID or a hart ID mapped at an index >=3D
nr_cpu_ids?

In arch/riscv/kernel/smp.c, __cpuid_to_hartid_map[NR_CPUS] initializes all
NR_CPUS slots to INVALID_HARTID and riscv_hartid_to_cpuid() scans all
NR_CPUS entries:

arch/riscv/kernel/smp.c:riscv_hartid_to_cpuid() {
	for (i =3D 0; i < NR_CPUS; i++)
		if (cpuid_to_hartid_map(i) =3D=3D hartid)
			return i;

	return -ENOENT;
}

When nr_cpu_ids < NR_CPUS, unpopulated slots at index >=3D nr_cpu_ids still
contain INVALID_HARTID, so riscv_hartid_to_cpuid(INVALID_HARTID) returns
an index >=3D nr_cpu_ids rather than -ENOENT.  Passing cpu >=3D nr_cpu_ids =
to
cpu_online(cpu) triggers WARN_ON_ONCE(cpu >=3D small_cpumask_bits) in
cpumask_check() (under CONFIG_DEBUG_PER_CPU_MAPS) and accesses
cpu_online_mask out of bounds; checking cpu >=3D nr_cpu_ids before
cpu_online(cpu) (as sse_event_set_target_cpu_nolock() does) avoids this.

[ ... ]
> +static int sse_cpu_teardown(unsigned int cpu)
> +{
> +	/* Only a regular CPU-offline callback may abort the CPUHP operation. */
> +	bool regular_offline =3D READ_ONCE(sse_available) &&
> +			       !READ_ONCE(sse_shutting_down);
> +	unsigned int next_cpu;
> +	struct sse_event *event, *tmp;
> +	int first_error =3D 0;
> +	int ret;
> +
> +	/* Do not dismantle CPU state while firmware can still deliver SSE. */
> +	ret =3D sse_events_mask();
> +	if (ret) {
> +		pr_warn("Failed to mask SSE on CPU %u during teardown: %d\n",
> +			cpu, ret);
> +		if (READ_ONCE(sse_shutting_down))
> +			atomic_set(&sse_teardown_failed, 1);
> +		/* CPUHP installation rollback and state removal cannot fail. */
> +		return regular_offline ? ret : 0;
> +	}
> +
> +	list_for_each_entry_safe(event, tmp, &events, list) {
> +		if (sse_event_is_global(event->evt_id))
> +			continue;
> +
> +		scoped_guard(preempt)
> +			ret =3D sse_teardown_event(event, cpu);
> +		if (ret && !first_error)
> +			first_error =3D ret;
> +		sse_release_cleanup_event(event);
> +		if (ret && regular_offline)
> +			goto restore_cpu;
> +	}
[ ... ]
> +	if (first_error) {
> +		/* An offline CPU is not revisited when this CPUHP state is removed. */
> +		atomic_set(&sse_teardown_failed, 1);
> +	}
> +
> +	return 0;
> +
> +restore_cpu:
> +	/*
> +	 * CPUHP leaves this CPU online when teardown returns an error. Restore
> +	 * every client-owned local event before making SSE delivery visible ag=
ain.
> +	 */
> +	ret =3D sse_restore_local_events(cpu);
> +	if (!ret)
> +		ret =3D sse_events_unmask();
> +	if (ret) {
> +		atomic_set(&sse_teardown_failed, 1);
> +		pr_warn("Failed to restore SSE after aborting CPU %u offline: %d\n",
> +			cpu, ret);
> +	} else {
> +		pr_warn("Aborted CPU %u offline after SSE teardown failed: %d\n",
> +			cpu, first_error);
> +	}
> +
> +	return first_error;
> +}

[Severity: High]
What happens in sse_cpu_teardown() when a post-boot _cpu_up() fails at a
hotplug state after CPUHP_AP_RISCV_SSE_ONLINE and rolls back?

After sse_init() sets sse_available =3D true, regular_offline is true during
a post-boot CPU-up rollback.  If a teardown call fails in
sse_cpu_teardown() during that rollback, jumping to restore_cpu
re-registers and re-enables local events, unmasks SSE on the hart, leaves
sse_teardown_failed unset if restore_cpu succeeds, and returns non-zero
first_error.  In kernel/cpu.c, returning an error from a teardown callback
during rollback triggers WARN_ON_ONCE(st->rollback) in cpuhp_thread_fun()
and stops remaining AP teardown callbacks, while cpuhp_up_callbacks()
proceeds to take the CPU down via takedown_cpu() with SSE unmasked and
events still registered in firmware.  Similarly, if sse_events_mask()
fails during a post-boot rollback, sse_cpu_teardown() returns ret without
setting sse_teardown_failed.

> +static int sse_pm_notifier(struct notifier_block *nb, unsigned long acti=
on,
> +			   void *data)
> +{
> +	int ret;
> +
> +	WARN_ON_ONCE(preemptible());
> +
> +	switch (action) {
> +	case CPU_PM_ENTER:
> +		ret =3D sse_events_mask();
> +		break;
> +	case CPU_PM_EXIT:
> +	case CPU_PM_ENTER_FAILED:
> +		if (READ_ONCE(sse_shutting_down))
> +			return NOTIFY_OK;
> +		ret =3D sse_events_unmask();
> +		break;
> +	default:
> +		return NOTIFY_DONE;
> +	}
> +
> +	if (ret)
> +		return notifier_from_errno(ret);
> +
> +	return NOTIFY_OK;
> +}

[Severity: High]
Does sse_pm_notifier() unmask SSE on a CPU before sse_cpu_online() has
initialized it or after sse_cpu_teardown() has already masked it?

sse_pm_notifier() unconditionally calls sse_events_unmask() on CPU_PM_EXIT
and CPU_PM_ENTER_FAILED whenever sse_shutting_down is false, without
checking whether SSE is currently active on this CPU:

_cpu_down()
  /* CPUHP_AP_RISCV_SSE_ONLINE */
  sse_cpu_teardown()
    sse_events_mask()
    /* tears down local events, migrates global events */
  /* cpuhp/%u parks at CPUHP_AP_ONLINE_IDLE; idle task runs until
   * takedown_cpu() at CPUHP_TEARDOWN_CPU (above CPUHP_AP_CPU_PM_STARTING)
   */
  do_idle()
    cpuidle_idle_call()
      cpu_pm_enter()
      cpu_pm_exit()
        sse_pm_notifier(..., CPU_PM_EXIT, ...)
          sse_events_unmask()  <-- unmasks SSE after teardown

The same premature unmasking can happen on CPU_PM_EXIT before
sse_cpu_online() runs (between cpu_pm_register_notifier() and
cpuhp_setup_state() in sse_init(), or on a newly onlined CPU idling at
CPUHP_AP_ONLINE_IDLE before cpuhp/%u reaches CPUHP_AP_RISCV_SSE_ONLINE,
before arch_sse_init_cpu() has set __sbi_sse_entry_task), or after an
aborted CPU offline where sse_restore_local_events() failed and
intentionally left the hart masked.

[ ... ]
> +/*
> + * Mask all CPUs and unregister all events on reboot or kexec.
> + */
> +static int sse_reboot_notifier(struct notifier_block *nb, unsigned long =
action,
> +			       void *data)
> +{
> +	int ret;
> +
> +	scoped_guard(mutex, &sse_mutex) {
> +		if (!sse_shutting_down) {
> +			WRITE_ONCE(sse_shutting_down, true);
> +			ret =3D cpu_pm_unregister_notifier(&sse_pm_nb);
> +			if (ret) {
> +				pr_warn("Failed to unregister CPU PM notifier: %d\n",
> +					ret);
> +				atomic_set(&sse_teardown_failed, 1);
> +			}
> +			/* Drain CPU PM callbacks and client enables before teardown. */
> +			synchronize_rcu();
> +			cpuhp_remove_state(CPUHP_AP_RISCV_SSE_ONLINE);
> +		}
> +	}
> +
> +	/* Normal kexec preserves firmware state but discards old kernel memory=
. */
> +	if (kexec_in_progress && atomic_read(&sse_teardown_failed))
> +		panic("SSE teardown failed; refusing unsafe kexec");
> +
> +	return NOTIFY_OK;
> +}

[Severity: Medium]
Can setting sse_shutting_down in sse_reboot_notifier() without holding
cpus_read_lock() race with an in-progress sse_cpu_teardown() or
sse_cpu_online() and trigger a kexec panic?

Normal CPU hotplug callbacks hold cpus_write_lock() but not sse_mutex, and
reboot notifiers run before migrate_to_reboot_cpu() disables CPU hotplug:

CPU0 (sse_cpu_teardown)           CPU1 (sse_reboot_notifier)
regular_offline =3D true;
...
                                  mutex_lock(&sse_mutex);
                                  WRITE_ONCE(sse_shutting_down, true);
sse_event_set_target_cpu_nolock()
  sse_event_enable_local()
    /* returns -ESHUTDOWN */
goto restore_cpu;
sse_restore_local_events()
  sse_event_enable_local()
    /* returns -ESHUTDOWN */
atomic_set(&sse_teardown_failed, 1);
                                  cpuhp_remove_state(...);
                                  if (kexec_in_progress &&
                                      atomic_read(&sse_teardown_failed))
                                    panic(...);  <-- panics on kexec

Even when no firmware call fails, sse_shutting_down flipping to true in
the middle of sse_cpu_teardown() causes sse_event_enable_local() to fail
with -ESHUTDOWN during global event migration and restore_cpu rollback,
leaving SSE masked on the CPU, setting sse_teardown_failed, and panicking
if kexec_in_progress is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202070003.4249=
1-12-zhangzhanpeng.jasper@bytedance.com?part=3D4
