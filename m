Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732476;
	b=r+bxieGW4dgsIbzp+uaNTmzdZDZfX3zgfNF58UJgegJu/O16PKmZRPiMjfYxQKI2UTSm
	 nYG+Mm9aHcGLyqLmJCBXg6vrCuPMavUsiss4QSiheVrGr8yUtK2govW2oDSDlWtJppm+q
	 kl3fxIEZZllV2Rue2K7/wzM8NXY3cDiNSm3Au18hEu8HM1O+wcqFIsQLbzkiRAw7OqpKI
	 2fbMOcYfxJOAopdXleg+5ksXzemwYmXuhOJkTwECm4o5R+ST8HM+y6AOh4104HrTkI2aW
	 8QILdCJoRPaJ81mW+HAtYoa/X/ZWRdPBpaaRlgX335RwmkfDaJbjse/aH+f5Pj0xzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g4hhzMoCO2rqJL3qDvfh2Q5eqGNEabmPy0xRaHqeh0g=;
	b=fBJPn4F1Ta1O7w0jAhAdb+wsyzx18VlnUjn/fVWJln5wF9thAFoLHaUQsufgKZiR8L4D
	 03efteh9NBx6rtre1ddGvOxdGGySH7P85LpgprdR1t1sa7H5pRmstk4PRFgP/XNk2NPgC
	 +RZrcW38od6+CHUKLM/9cYiyuXUdM4ZrEcZSV3OXMQUm5GZp7ItZnKjIqhZDyZI0No4kS
	 +MWSaDiaRWFtzLydlrEiKSrvJqsg/4jx6XtQf/I6SXmPlYZdDPiaBSFSXq1DujKRbAa2J
	 tFXLG6LS2vgXydb2aVlFHC8Vkp3bxUmuYSq015cjcbqtccK7AqD6j+iZh6wE4zT+QBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eo8L82Ai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F857606A31F
	for <linux-tegra@vger.kernel.org>; Thu, 31 Dec 2026 15:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eo8L82Ai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB851F000C4;
	Thu, 31 Dec 2026 15:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798732475;
	bh=g4hhzMoCO2rqJL3qDvfh2Q5eqGNEabmPy0xRaHqeh0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eo8L82AintJ7sH+DJzNV8HjBfbFktKPu5JPPavac3nJEhM1GOTyWkgl67wlbLTEHj
	 2hUotnc45YAoSH/a+HlNIARzZQHEv5ZK05d4Gmhxyxm9bSzK5NW6zvTWnBGx6wQekQ
	 jWbgjZ3MhCOOIiejjA/av5Xjwbuua6K8DxPrwnSZ3Z3ogJhldkR4r6BmungiQUgy+X
	 20FG05ME1v54JMm5arByI/81+ix+LT3hpUF9rHEfX3H+qW4gu+1DN/oA9Sq/9nJ3Us
	 em9nvQHd0DuoNdhPU7JPiFKBoHvajtw2r4blOAMUoIs+HpLzcm23OOqfRbPJG9+Ue4
	 iiHzIYGWjszZg==
Message-ID: <sashiko-outbox-294082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] staging: nvec: balance I2C slave clock and IRQ teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshat Tiwari" <tiwariakshat578@gmail.com>
Cc: linux-tegra@vger.kernel.org
In-Reply-To: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>
References: <CAMXf-7=q1ekbuY4Su1K5um1Fwqqjuenhx-dG1=xyBeQKNjJFCg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-tegra@vger.kernel.org
List-Id: <linux-tegra.vger.kernel.org>
List-Post: <mailto:linux-tegra@vger.kernel.org>
List-Help: <mailto:linux-tegra+help@vger.kernel.org>
List-Subscribe: <mailto:linux-tegra+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-tegra+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-tegra+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 15:54:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] staging: nvec: malformed Signed-off-by trailer missing angle
  brackets
- [Medium] staging: nvec: unused nvec_reset_transfer_state() when
  PM_SLEEP is disabled
- [Medium] staging: nvec: nvec_write_sync() leaks last_sync_msg on async
  write failure
- [Medium] staging: nvec: premature free of active TX msg on remove
  while IRQ enabled
- [Medium] staging: nvec: TOCTOU lost rx_work wakeup in
  nvec_rx_completed()
- [Medium] staging: nvec: up to 5s suspend stall in nvec_suspend()
- [Low] staging: nvec: unnecessary sync_write_lock on input events in
  nvec_dispatch()
--

commit d47ebf8e81cef40b347fc30855a9d2bd7b7739c9
Author: Akshat Tiwari <tiwariakshat578@gmail.com>

> staging: nvec: balance I2C slave clock and IRQ teardown
>
> Hi,
>
> Please find attached my patch for the NVIDIA NVEC driver.
>
> The patch improves I2C slave clock and IRQ handling during
> initialization, suspend, resume, and device removal. It also handles
> pending write operations and cleans up queued messages during
> shutdown.
>
> The patch is also available on my GitHub fork:
>
> https://github.com/akshatsmokesweed/linux/tree/nvec-remove-teardown
>
> The branch is based on upstream commit:
> f69035c81d74357401522b7e4275fa6d7f482a85
>
> Signed-off-by: Akshat Tiwari tiwariakshat578@gmail.com
>
> Regards,
> Akshat Tiwari

[Severity: High]
The Signed-off-by trailer is missing angle brackets around the email
address.  It should be:

  Signed-off-by: Akshat Tiwari <tiwariakshat578@gmail.com>

> diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
> index 7f3b39e7a5895..b3f3f6a886b6c 100644
> --- a/drivers/staging/nvec/nvec.c
> +++ b/drivers/staging/nvec/nvec.c

[ ... ]

> @@ -298,38 +330,79 @@ int nvec_write_sync(struct nvec_chip *nvec,
>  		    const unsigned char *data, short size,
>  		    struct nvec_msg **msg)
>  {

[ ... ]

> +	spin_lock_irqsave(&nvec->sync_write_lock, flags);
> +	reinit_completion(&nvec->sync_write);
> +	pending =3D (data[1] << 8) + data[0];
> +	nvec->sync_write_pending =3D pending;
> +	nvec->sync_write_status =3D -EINPROGRESS;
> +	nvec->last_sync_msg =3D NULL;
> +	spin_unlock_irqrestore(&nvec->sync_write_lock, flags);
> +
> +	ret =3D nvec_write_async(nvec, data, size);
> +	if (ret) {
> +		spin_lock_irqsave(&nvec->sync_write_lock, flags);
> +		if (nvec->sync_write_status =3D=3D -EINPROGRESS) {
> +			nvec->sync_write_pending =3D 0;
> +			nvec->sync_write_status =3D ret;
> +		}
> +		spin_unlock_irqrestore(&nvec->sync_write_lock, flags);
> +		goto out_unlock;
>  	}

[Severity: Medium]
Can this error path leak nvec->last_sync_msg from nvec->msg_pool?

Because sync_write_pending and sync_write_status are published before
nvec_write_async(), a delayed RX response matching the same command can
complete the sync write while nvec_write_async() is failing (for example
with -ESHUTDOWN during suspend):

CPU0 (nvec_write_sync)            CPU1 (nvec_dispatch)
sync_write_status =3D -EINPROGRESS
nvec_write_async()
  ... fails with -ESHUTDOWN ...
                                  matches sync_write_pending
                                  sync_write_status =3D 0
                                  last_sync_msg =3D msg
                                  msg =3D NULL  (not freed)
if (ret)
  sync_write_status !=3D -EINPROGRESS
  goto out_unlock  <-- last_sync_msg stranded

The next nvec_write_sync() overwrites nvec->last_sync_msg with NULL
without freeing the previous message, permanently leaking that slot from
the 64-entry msg_pool.  Detaching and freeing nvec->last_sync_msg in this
error path when sync_write_status is already 0 avoids the leak.

[ ... ]

> @@ -399,10 +473,19 @@ static void nvec_request_master(struct work_struct =
*work)
> =20
>  		spin_lock_irqsave(&nvec->tx_lock, flags);
> =20
> +		if (atomic_read(&nvec->i2c_state) =3D=3D NVEC_I2C_REMOVED) {
> +			list_del_init(&msg->node);
> +			nvec_msg_free(nvec, msg);
> +			break;
> +		}
> +
>  		if (err > 0) {
>  			list_del_init(&msg->node);
>  			nvec_msg_free(nvec, msg);
>  		}
> +
> +		if (atomic_read(&nvec->i2c_state) =3D=3D NVEC_I2C_SUSPENDED)
> +			break;
>  	}
>  	spin_unlock_irqrestore(&nvec->tx_lock, flags);
>  }

[Severity: Medium]
Can freeing msg here cause a use-after-free on nvec->tx while the IRQ is
still enabled?

tegra_nvec_remove() keeps nvec->irq enabled across
disable_work_sync(&nvec->tx_work).  If ec_transfer times out (err =3D=3D 0)
while the EC is actively reading in state 3, nvec->tx still points to msg
when this branch returns the slot to msg_pool:

kworker (nvec_request_master)     <hardirq> (nvec_interrupt)
wait_for_completion...()          state 2 -> nvec_tx_set()
                                    nvec->tx =3D msg; state =3D 3
  times out (err =3D=3D 0)
i2c_state =3D=3D NVEC_I2C_REMOVED
  list_del_init(&msg->node)
  nvec_msg_free(nvec, msg)
                                  nvec_msg_alloc() reuses slot
                                  state 3: nvec->tx->data[pos++]
                                    <-- use-after-free / corruption

An incoming RX interrupt or an in-flight nvec_write_async() can
reallocate the freed pool slot while nvec_interrupt() still reads
nvec->tx->data and updates nvec->tx->pos.  Because tegra_nvec_remove()
already calls nvec_drain_messages() after nvec_disable_i2c_slave(),
breaking out without freeing msg when err <=3D 0 avoids the race.

[ ... ]

> @@ -452,15 +535,26 @@ static void nvec_dispatch(struct work_struct *work)
>  		list_del_init(&msg->node);
>  		spin_unlock_irqrestore(&nvec->rx_lock, flags);
> =20
> -		if (nvec->sync_write_pending =3D=3D
> -		      (msg->data[2] << 8) + msg->data[0]) {
> -			dev_dbg(nvec->dev, "Sync write completed!\n");
> -			nvec->sync_write_pending =3D 0;
> -			nvec->last_sync_msg =3D msg;
> -			complete(&nvec->sync_write);
> -		} else {
> -			parse_msg(nvec, msg);
> +		if (atomic_read(&nvec->i2c_state) =3D=3D NVEC_I2C_REMOVED) {
>  			nvec_msg_free(nvec, msg);
> +		} else {
> +			spin_lock_irqsave(&nvec->sync_write_lock, flags);
> +			if (nvec->sync_write_status =3D=3D -EINPROGRESS &&
> +			    nvec->sync_write_pending =3D=3D
> +			    (msg->data[2] << 8) + msg->data[0]) {
> +				dev_dbg(nvec->dev, "Sync write completed!\n");
> +				nvec->sync_write_pending =3D 0;
> +				nvec->sync_write_status =3D 0;
> +				nvec->last_sync_msg =3D msg;
> +				complete(&nvec->sync_write);
> +				msg =3D NULL;
> +			}
> +			spin_unlock_irqrestore(&nvec->sync_write_lock, flags);
> +
> +			if (msg) {
> +				parse_msg(nvec, msg);
> +				nvec_msg_free(nvec, msg);
> +			}
>  		}
>  		spin_lock_irqsave(&nvec->rx_lock, flags);
>  	}

[Severity: Low]
Does sync_write_lock need to be taken for asynchronous event packets?

Keyboard and PS/2 input events have bit 7 set in msg->data[0] and can
never match a synchronous command response.  Guarding this block with
if (!nvec_msg_is_event(msg)) avoids taking an IRQ-disabling spinlock on
every input event.

[ ... ]

> @@ -516,16 +612,19 @@ static void nvec_rx_completed(struct nvec_chip *nve=
c)
>  	 * Add the received data to the work list and move the ring buffer
>  	 * pointer to the next entry.
>  	 */
> -	list_add_tail(&nvec->rx->node, &nvec->rx_data);
> +	list_add_tail(&msg->node, &nvec->rx_data);
> =20
>  	spin_unlock(&nvec->rx_lock);
> =20
> +	nvec->rx =3D NULL;
>  	nvec->state =3D 0;
> =20
> -	if (!nvec_msg_is_event(nvec->rx))
> +	if (!nvec_msg_is_event(msg))
>  		complete(&nvec->ec_transfer);
> =20
> -	schedule_work(&nvec->rx_work);
> +	if (atomic_read(&nvec->i2c_state) =3D=3D NVEC_I2C_ACTIVE ||
> +	    atomic_read(&nvec->i2c_state) =3D=3D NVEC_I2C_STARTING)
> +		schedule_work(&nvec->rx_work);
>  }

[Severity: Medium]
Can reading nvec->i2c_state twice here miss scheduling rx_work during
tegra_init_i2c_slave()?

tegra_init_i2c_slave() enables the IRQ in NVEC_I2C_STARTING and then
transitions to NVEC_I2C_ACTIVE:

CPU0 (tegra_init_i2c_slave)       CPU1 (nvec_rx_completed)
i2c_state =3D NVEC_I2C_STARTING
enable_irq(nvec->irq)
                                  1st atomic_read() -> STARTING (false)
i2c_state =3D NVEC_I2C_ACTIVE
                                  2nd atomic_read() -> ACTIVE (false)
                                  schedule_work(&nvec->rx_work) skipped
                                    <-- message stranded on rx_data

During tegra_nvec_probe() or tegra_nvec_remove(), nothing else schedules
rx_work afterward, leaving the message queued until another RX arrives.
Reading nvec->i2c_state once into a local variable fixes the race.

[ ... ]

> @@ -760,17 +892,91 @@ static void tegra_init_i2c_slave(struct nvec_chip *=
nvec)

[ ... ]

> +static void nvec_reset_transfer_state(struct nvec_chip *nvec)
> +{
> +	if (nvec->rx) {
> +		nvec_msg_free(nvec, nvec->rx);
> +		nvec->rx =3D NULL;
> +	}
> +
> +	nvec->tx =3D NULL;
> +	nvec->state =3D 0;
>  }
> -#endif

[Severity: Medium]
Does nvec_reset_transfer_state() trigger a -Wunused-function warning
(and build failure with CONFIG_WERROR=3Dy) when CONFIG_PM_SLEEP is
disabled?

Its only caller is nvec_suspend() under #ifdef CONFIG_PM_SLEEP, and
MFD_NVEC does not depend on PM_SLEEP.  Moving it inside #ifdef
CONFIG_PM_SLEEP or marking it __maybe_unused avoids the warning.

[ ... ]

> @@ -926,7 +1160,12 @@ static int nvec_suspend(struct device *dev)
>  	if (!err)
>  		nvec_msg_free(nvec, msg);
> =20
> -	nvec_disable_i2c_slave(nvec);
> +	nvec_set_i2c_state(nvec, NVEC_I2C_SUSPENDED);
> +	nvec_abort_sync_write(nvec);
> +	wait_event(nvec->api_wait, !atomic_read(&nvec->api_users));
> +	flush_work(&nvec->tx_work);
> +	nvec_disable_i2c_slave(nvec, NVEC_I2C_SUSPENDED);
> +	nvec_reset_transfer_state(nvec);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can flush_work(&nvec->tx_work) stall suspend for up to 5 seconds?

nvec_abort_sync_write() only completes nvec->sync_write and never wakes
nvec->ec_transfer, which nvec_request_master() waits on with a 5000 ms
timeout.  Because nvec_power_driver has no suspend callback and its
nvec_power_poll() runs on unfreezable system_wq, it can queue a TX
message while i2c_state is still NVEC_I2C_ACTIVE; once ap_suspend
completes, nvec_request_master() transmits to the already-suspended EC
and blocks for the full 5 seconds.

Note that completing ec_transfer on suspend also requires checking
NVEC_I2C_SUSPENDED before if (err > 0) in nvec_request_master(), so the
unsent message stays queued for resume instead of being freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAMXf-7=3Dq1ekbuY4S=
u1K5um1Fwqqjuenhx-dG1=3DxyBeQKNjJFCg@mail.gmail.com?part=3D1
