Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266697;
	b=2T61LYzs3DkGx0UHQtqVlISaEly1JD5slDMBI4Jgm97Ob0CCQASbEeGmNl0jjadTKid/
	 jNpWfjUNzli42NaPNXEA7HjDeUOKw1TXtScNUYfANJNyHj7rAFswGqO+AeFCCnY4yP7PD
	 nbZcR8VzswewwW1CmnUWyVGDIXfLxqZx0acghaBWNphbd3lBztqQq82/EYCCf1/LkCPmA
	 JCmHzTFUsf9tU5Zjr5d/VAe8iBxmKwk7cP1+E1iziu2NGxciS+4vVD8K1hIaiYKbv9Es0
	 LHgEovG807yaQKHYOzgjQ+aIogpcV6MCTh44dxC4NZo649A2RKiVcC35HFFFOAqxkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AOoM4cfXbXUFF0MD3EauBHZND/a1VbwOmGr5QZxcaF0=;
	b=mfiEi2B4sXXvXaSgDw8uWURygt6w99Qy9tztxEjXa+ZvOlc5j1aaOkmrfi8Vfdsgn3GM
	 VYe1txO5pKCa7XF7GCVZuuaxT670FbGStCJ/YKqkeBvLS4C8WaxtgLZKlKshm9wIyYxyy
	 CmUbCMVQgjzIn0sAvXApZJs/t2e71USQ176DwczJNRon5FyfafYg6oXsmTX5WRfgnRc4Q
	 FZ7By8Xo56j+a9Xshxucj8RGQKBEmrCYjRs54Qd6Cq7uTavWGLYeKh3dlT4jEij7go2HH
	 ssTKX6oM3j2irbPTsR5W5bUA2OVsuhLk0Bw+VB9wdnNyWS1Kx7bjFY1O03hN4LxUw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7oels4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F19606A329
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7oels4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993DC1F01564;
	Mon, 14 Dec 2026 16:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266696;
	bh=AOoM4cfXbXUFF0MD3EauBHZND/a1VbwOmGr5QZxcaF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eb7oels4BZG1w4SOsNKgMfmMRVSDGvHcNB1NK5Foojbmi8YNLq54pj1DmhZ4kcwWR
	 H/Q/L5v8ky/8xbtKGPhmc/ZUiYOJqD7FS/0+FFnUWkA5nKHU7/Lw5BNWvb15L+suq8
	 PgHvgtfObRkOj+aLVejo/ogArBzJFpcAY9fMID7QWFX/O6WRMHu3LF8cakjlwYk/OE
	 FKweG97BQJFbOK8NewzXbPp1QKhtPUv5ZDBd4JzcUu6U9xmN7StLGwfgKNqK4Ggx+J
	 plE15visu3WCQL2MbSQdj0wNZHu14ti7ZiKJkAB+J6Vl5apeGEup2T/p8XB9qYvyd7
	 xUfQUBJuOkSjg==
Message-ID: <sashiko-outbox-269037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziqiang Xia" <xiazq123666@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-emdoor-intel-wmi-rfc-v4-2-220a659792f9@gmail.com>
References: <20261214-emdoor-intel-wmi-rfc-v4-0-220a659792f9@gmail.com>
 <20261214-emdoor-intel-wmi-rfc-v4-2-220a659792f9@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 16:44:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/x86: ewmi_event_probe() binds without protocol
  version check
--

commit d728aa687b51fd3becf4a93673035bebd7e8241e
Author: Ziqiang Xia <xiazq123666@gmail.com>

platform/x86: Add Emdoor Intel EWMI platform driver

This commit adds the emdoor-intel-wmi driver for Emdoor Intel EWMI laptops,
exposing fan tachometers, platform profiles, touchpad state, and WMI hotkey
events.

> diff --git a/drivers/platform/x86/emdoor-intel-wmi.c b/drivers/platform/x=
86/emdoor-intel-wmi.c
> new file mode 100644
> index 0000000000000..03e2c128a1b77
> --- /dev/null
> +++ b/drivers/platform/x86/emdoor-intel-wmi.c

[ ... ]

> +static int ewmi_event_probe(struct wmi_device *wdev, const void *context)
> +{
> +	struct ewmi_event *ev;
> +	int ret;
> +
> +	ev =3D devm_kzalloc(&wdev->dev, sizeof(*ev), GFP_KERNEL);
> +	if (!ev)
> +		return -ENOMEM;
> +
> +	ret =3D devm_mutex_init(&wdev->dev, &ev->lock);
> +	if (ret)
> +		return ret;
> +
> +	ev->input =3D devm_input_allocate_device(&wdev->dev);
> +	if (!ev->input)
> +		return -ENOMEM;
> +
> +	ev->input->name =3D "Emdoor EWMI hotkeys";
> +	ev->input->phys =3D "wmi/input0";
> +	ev->input->id.bustype =3D BUS_HOST;
> +	ret =3D sparse_keymap_setup(ev->input, ewmi_keymap, NULL);
> +	if (ret)
> +		return ret;
> +
> +	dev_set_drvdata(&wdev->dev, ev);
> +	return input_register_device(ev->input);
> +}

[Severity: Medium]
Should ewmi_event_probe() gate the hotkey input device on the protocol
version check?

ewmi_method_probe() rejects any protocol version other than 1.0.1.0 with
-ENODEV, but ewmi_event_driver binds independently.  On a machine sharing
EWMI_EVENT_GUID with another version, ewmi_event_notify() still feeds WMI
events into the v1.0.1.0 ewmi_keymap and can emit spurious key events.

Since ewmi_event_notify() already broadcasts events on ewmi_event_chain and
ewmi_method_event() matches by parent device, moving the input device
registration and key reporting into ewmi_method after the version check
would consistently gate all interfaces on version 1.0.1.0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-emdoor-int=
el-wmi-rfc-v4-0-220a659792f9@gmail.com?part=3D2
