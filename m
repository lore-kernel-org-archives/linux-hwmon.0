Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096469;
	b=0ENe4sLFS6DTxtgN4FNhT3x8Y/Pq6nfICQDpe+37u2ILMVwPXTmQD8YvN2WOKzKiX85x
	 Cz3kx9u6875F8IayTVaDU7ZA1us0UOVux0Mg8kKsHdGLL0gN9aUbuYZ8uR2d+BLM8KWIR
	 CIYZ4ISx4Gf7w22XIXXcRl7xmwXcQKUCa3p6gg271823NPD65ZVGUMsOK2SiSPSRVdqzJ
	 5ORORJakj1sGIOOM6Cobm9sOBKgJZCGSHld+/19jIWF4Z3Dnk9eIHaivQI3gA6ZKyiJ/y
	 PGFiGcEbpeKYbanY3oKPJoz/RL6fnZP6xy8ser04ImaOJg2hYguigc4kq/qw5+0FJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096469;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XOue+YIHLbvrpao8o1Fdpid14ulKXHMxA7p7ruDtJ54=;
	b=5sL1f3ThWpX8hWIb/tJ7KLLo/YEAdbNADn83i98DwmddDdAfzaRne9ZWf/zyHO7se7UG
	 Y/BGzDSZkt3OroifLtnEG9g7tLoZPzdGG8hMIvzvIlpFhNRS0u/Fk6utmA4OjGjNS0U+I
	 X3YmfGPE6aza4pR7dlebIo4Gh2WkOmDpXzNb9Y1BBcBzGKik1yWrTL6MeulXvsvMAYSWk
	 W3SyQ2g2QP3X52cO6lx9K6XZSKsD7CX7Z24AKauNrzxUBTMJeNcwC77o17TcXeQsppRHv
	 diGIYR1nCnJGsRjrLaNryP8uKwbOvbS+gE7vtZ8kWnhSGrmVUob5/xcrkfMRh6Zuw2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=U20zLoci;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BD7606A31D;
	Sat, 12 Dec 2026 17:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=U20zLoci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=XOue+YIHLbvrpao8o1Fdpid14ulKXHMxA7p7ruDtJ54=; t=1797096469; x=1798306069; 
	b=U20zLoci3uvC4nBXDc0N+OFRY6AzEA+ue+JI2bZ01HzlmkQGmPGJqFTswSWF4jKDM2e4X/5Am0C
	5YKZrFkLnYAarRKElA5/9/S+X352O10opvIr+YTY3/3t0wuGg0sI2WCmDHIQS3EFeVdwVresI3OCM
	+6ImhCUhBuCJRHVf6U+sbiuXv3AY1CrqcPtntLD4hnOKMG5dzt0Yrsdecq7/vDf5NpjEjE4OVsebh
	tiTU9omxMapxIRTEmXdON3g6Z1wgn9yCzplyqXnM6oEtB8EkQbAn6nLDSACEMEzSaAiEzWMlEYYcL
	7waWmNFQkhf6qrE+sKD7BQFfVzfhwx11uLuw==;
Date: Sat, 12 Dec 2026 18:27:23 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <20261212182723.10b9f120@kemnade.info>
In-Reply-To: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
	<20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
	<179685379814.65207.2456386783788588697.b4-review@b4>
	<CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 16:06:10 +0100
Michiel van Beers <michielvanbeers@gmail.com> wrote:

> On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:
> > Please keep the entire comment block C++ so it looks consistent.  
> 
> Will do, in both drivers.
> 
> > > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > > + return -EINVAL;  
> >
> > Should be -ENODATA (see set_machine_constraints()).  
> 
> I suggest dropping the calibration check altogether in v3. I reviewed
> how tps65185, fp9931 and sy7636a handle VCOM enable: none of them
> checks, they enable VCOM with the value the chip holds. The MAX17135
> datasheet also describes the factory value as an ordinary preset. The
> driver would only warn at probe when DVR holds a default value.
> 
There are differences here, while FP9931 and SY7636a do not have
calibrated values in nvmem. TPS65185 has.

Regards,
Andreas
