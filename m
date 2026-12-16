Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430081;
	b=R6Toye3w5ujs3aL42Mji7qGqJR1bP9G60YDuxURr6CxlEAxxiolA38pJoF45KEkPnBz3
	 Z5EsanBzEny8VdHow/5WW3AfYo1zIgZ7o/qhBijZyJPcQySqWeXqNQRdeXY0omMhxwnRy
	 GD/R0fNF2qqIYT0nVXEMl+za0O8Zey1HWyKyWwWYkbkMK8wxUQvLzTZyVbzaZMaiMWjKf
	 vNqTkWgQQamr+qA8gjoUWuHk78wAXiiPLTSzsuVapy3cyyx2ImWkZi3lns+Z2NvqJE1xp
	 0evR0Doc30BGqIB1IO40EXyieOjehg0Z0UnkobF4b2oU8Jncrh8HWOnlAoiWNTPdd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430081;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OckhF1jfvreula+Zc1YIi7lFA7xcDohgf1KONercD9E=;
	b=1bN6en5us6x+NDYqiwNxX9BwEOcoPMc+/wOA23QcdlCtUCupWIjj7M9RQacLDFQlZPkc
	 6UYnjhidRQ5sZ8GsQmypoZCTp/KO9a4WEjImw4X5SCyoWWIPBHNN1LjhMkswIGm4sKplG
	 4vfCJIR48zSr6O64Nm6YjEfNjCUXfZaAFdw409cwbWvTXc0d/xlZS5Qnb3yawG1PNM2Jm
	 Ndg1FW2HCQOGWsH0PcgpZoANw7Mrp+ZXaaS/o5rN9JxmSXMJfjpBLYmYRvoQ+r5f4Bu9L
	 qrx+8oool6L5gkUbyvoEG3LED8esYahL/01qXvbAe33zA0nEqhd7EkGjQsxUxIHhknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=PvCrO0Xe;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8731606A320
	for <linux-tegra@vger.kernel.org>; Wed, 16 Dec 2026 14:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8731606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=PvCrO0Xe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797430078; x=1797689278;
	bh=OckhF1jfvreula+Zc1YIi7lFA7xcDohgf1KONercD9E=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=PvCrO0Xee6CRZcLcp+PRhzkeK3o4Xk/xR0WVn8ASvQLhC/jb0Nle9zyhbkwjM4jvn
	 d4IaTMVnTob9PloPG6GtchDFtg3xGnbzlMAzab9g9PehVWSuCsKPTv4RPaH5wFqtnU
	 LA6wSOef2y1PAmwva4xPXzkX7zpg9lxt+XLJ7baO/XCPtUm9RR4thu1cvdwif7udj8
	 462aHVMrUDKQ/6/H7Hw7CXhguXk6P1KOWjVKsYaCWt1j73yWEu7hC0M3QpCwREK64V
	 gZGoGU3jnL0LVOgjuryZpDKbnddjOiBwYc+L0VtJH2gUrjyT7WQrzyD7Uz0QYVRA+t
	 XdD5oRRkHfBTA==
Date: Wed, 16 Dec 2026 14:07:53 +0000
To: "Rafael J. Wysocki" <rafael@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>, "linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>, Aaron Kling <webgeek1234@gmail.com>, Sumit Gupta <sumitg@nvidia.com>
Subject: [PATCH] cpufreq: tegra: Free policy-owned OPP frequency tables
Message-ID: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: f6d2eba0b2907d567c8c11cb2e8bdc4e2007e7e0
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tegra186 and Tegra194 allocate a frequency table for the optional OPP and
interconnect path. Policy exit leaves it allocated, while the alternative
BPMP LUT belongs to the platform device.

Free only the policy-owned table on exit. Add the missing Tegra186 exit
hook and release its static OPP table there. Also unwind the OPP table and
any allocated frequency table when setup fails, and reject a LUT with no
matching OPP entries.

An ARM64 QEMU KUnit test called the exit paths with synthetic policies.
Tegra186 had no exit callback and Tegra194 freed no dynamic table before
this change. Both now release policy-owned tables without freeing the
BPMP-owned LUT. Actual Tegra BPMP hardware was not tested.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 85976d3774be ("cpufreq: tegra186: add OPP support and set bandwidth"=
)
Fixes: f41e1442ac5b ("cpufreq: tegra194: add OPP support and set bandwidth"=
)

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/cpufreq/tegra186-cpufreq.c | 35 ++++++++++++++++++++++++++----
 drivers/cpufreq/tegra194-cpufreq.c | 26 ++++++++++++++++++----
 2 files changed, 53 insertions(+), 8 deletions(-)

diff --git a/drivers/cpufreq/tegra186-cpufreq.c b/drivers/cpufreq/tegra186-=
cpufreq.c
index 549a678cf9634b47ca89747d3aece55fa4eb90a6..ebaa35666141cc82d3e3fda4b98=
b01aab021edc9 100644
--- a/drivers/cpufreq/tegra186-cpufreq.c
+++ b/drivers/cpufreq/tegra186-cpufreq.c
@@ -8,6 +8,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/slab.h>
 #include <linux/units.h>
=20
 #include <soc/tegra/bpmp.h>
@@ -122,7 +123,8 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpuf=
req_policy *policy,
 =09max_opps =3D dev_pm_opp_get_opp_count(cpu_dev);
 =09if (max_opps <=3D 0) {
 =09=09dev_err(cpu_dev, "Failed to add OPPs\n");
-=09=09return max_opps;
+=09=09ret =3D max_opps ?: -EINVAL;
+=09=09goto remove_opp;
 =09}
=20
 =09/* Disable all opps and cross-validate against LUT later */
@@ -136,8 +138,10 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpu=
freq_policy *policy,
 =09}
=20
 =09freq_table =3D kzalloc_objs(*freq_table, (max_opps + 1));
-=09if (!freq_table)
-=09=09return -ENOMEM;
+=09if (!freq_table) {
+=09=09ret =3D -ENOMEM;
+=09=09goto remove_opp;
+=09}
=20
 =09/*
 =09 * Cross check the frequencies from BPMP-FW LUT against the OPP's prese=
nt in DT.
@@ -151,12 +155,16 @@ static int tegra_cpufreq_init_cpufreq_table(struct cp=
ufreq_policy *policy,
=20
 =09=09ret =3D dev_pm_opp_enable(cpu_dev, pos->frequency * HZ_PER_KHZ);
 =09=09if (ret < 0)
-=09=09=09return ret;
+=09=09=09goto free_table;
=20
 =09=09freq_table[j].driver_data =3D pos->driver_data;
 =09=09freq_table[j].frequency =3D pos->frequency;
 =09=09j++;
 =09}
+=09if (!j) {
+=09=09ret =3D -EINVAL;
+=09=09goto free_table;
+=09}
=20
 =09freq_table[j].driver_data =3D pos->driver_data;
 =09freq_table[j].frequency =3D CPUFREQ_TABLE_END;
@@ -169,6 +177,12 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpu=
freq_policy *policy,
 =09tegra_cpufreq_set_bw(policy, freq_table[j - 1].frequency);
=20
 =09return ret;
+
+free_table:
+=09kfree(freq_table);
+remove_opp:
+=09dev_pm_opp_of_remove_table(cpu_dev);
+=09return ret;
 }
=20
 static int tegra186_cpufreq_init(struct cpufreq_policy *policy)
@@ -246,6 +260,18 @@ static unsigned int tegra186_cpufreq_get(unsigned int =
cpu)
 =09return (cluster->ref_clk_khz * ndiv) / cluster->div;
 }
=20
+static void tegra186_cpufreq_exit(struct cpufreq_policy *policy)
+{
+=09struct tegra186_cpufreq_data *data =3D cpufreq_get_driver_data();
+=09unsigned int cluster =3D data->cpus[policy->cpu].bpmp_cluster_id;
+
+=09if (policy->freq_table =3D=3D data->clusters[cluster].bpmp_lut)
+=09=09return;
+
+=09kfree(policy->freq_table);
+=09dev_pm_opp_of_cpumask_remove_table(policy->related_cpus);
+}
+
 static struct cpufreq_driver tegra186_cpufreq_driver =3D {
 =09.name =3D "tegra186",
 =09.flags =3D CPUFREQ_HAVE_GOVERNOR_PER_POLICY |
@@ -254,6 +280,7 @@ static struct cpufreq_driver tegra186_cpufreq_driver =
=3D {
 =09.verify =3D cpufreq_generic_frequency_table_verify,
 =09.target_index =3D tegra186_cpufreq_set_target,
 =09.init =3D tegra186_cpufreq_init,
+=09.exit =3D tegra186_cpufreq_exit,
 };
=20
 static struct cpufreq_frequency_table *tegra_cpufreq_bpmp_read_lut(
diff --git a/drivers/cpufreq/tegra194-cpufreq.c b/drivers/cpufreq/tegra194-=
cpufreq.c
index cf493a03b6e518563d4e7a75fd9f2aab7c7b5c75..8402471e3897b8c6f61fb3f4f2b=
adfb6cd3caeee 100644
--- a/drivers/cpufreq/tegra194-cpufreq.c
+++ b/drivers/cpufreq/tegra194-cpufreq.c
@@ -576,7 +576,8 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpuf=
req_policy *policy,
 =09=09max_opps =3D dev_pm_opp_get_opp_count(cpu_dev);
 =09=09if (max_opps <=3D 0) {
 =09=09=09dev_err(cpu_dev, "Failed to add OPPs\n");
-=09=09=09return max_opps;
+=09=09=09ret =3D max_opps ?: -EINVAL;
+=09=09=09goto remove_opp;
 =09=09}
=20
 =09=09/* Disable all opps and cross-validate against LUT later */
@@ -595,8 +596,10 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpu=
freq_policy *policy,
 =09}
=20
 =09freq_table =3D kzalloc_objs(*freq_table, (max_opps + 1));
-=09if (!freq_table)
-=09=09return -ENOMEM;
+=09if (!freq_table) {
+=09=09ret =3D -ENOMEM;
+=09=09goto remove_opp;
+=09}
=20
 =09/*
 =09 * Cross check the frequencies from BPMP-FW LUT against the OPP's prese=
nt in DT.
@@ -611,12 +614,16 @@ static int tegra_cpufreq_init_cpufreq_table(struct cp=
ufreq_policy *policy,
=20
 =09=09ret =3D dev_pm_opp_enable(cpu_dev, pos->frequency * KHZ);
 =09=09if (ret < 0)
-=09=09=09return ret;
+=09=09=09goto free_table;
=20
 =09=09freq_table[j].driver_data =3D pos->driver_data;
 =09=09freq_table[j].frequency =3D pos->frequency;
 =09=09j++;
 =09}
+=09if (!j) {
+=09=09ret =3D -EINVAL;
+=09=09goto free_table;
+=09}
=20
 =09freq_table[j].driver_data =3D pos->driver_data;
 =09freq_table[j].frequency =3D CPUFREQ_TABLE_END;
@@ -626,6 +633,12 @@ static int tegra_cpufreq_init_cpufreq_table(struct cpu=
freq_policy *policy,
 =09dev_pm_opp_set_sharing_cpus(cpu_dev, policy->cpus);
=20
 =09return ret;
+
+free_table:
+=09kfree(freq_table);
+remove_opp:
+=09dev_pm_opp_of_remove_table(cpu_dev);
+=09return ret;
 }
=20
 static int tegra194_cpufreq_init(struct cpufreq_policy *policy)
@@ -708,8 +721,13 @@ static int tegra194_cpufreq_offline(struct cpufreq_pol=
icy *policy)
=20
 static void tegra194_cpufreq_exit(struct cpufreq_policy *policy)
 {
+=09struct tegra194_cpufreq_data *data =3D cpufreq_get_driver_data();
+=09u32 clusterid =3D data->cpu_data[policy->cpu].clusterid;
 =09struct device *cpu_dev =3D get_cpu_device(policy->cpu);
=20
+=09if (policy->freq_table !=3D data->bpmp_luts[clusterid])
+=09=09kfree(policy->freq_table);
+
 =09dev_pm_opp_remove_all_dynamic(cpu_dev);
 =09dev_pm_opp_of_cpumask_remove_table(policy->related_cpus);
 }

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


