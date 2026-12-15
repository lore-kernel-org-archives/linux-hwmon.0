Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349944;
	b=cHSUHCNva0qv4arzBwWHJ2+ljWjNu954J4NXUT2KCmesOpsyw/zNiBzodIDGQwYMhTAm
	 N7AQ0952kvD1Ms1HVMqtGJKFEHAmeS9VMfCqZkFWSy6CwoYYeMnDL+YULoeEM+X1zyhHF
	 jOM+q117cV5yQQH5DcgX1e2ky5xiUaKTOJZuklrO9NPLY0oaljHU3OagwIsgR9NuYlCTa
	 mLNOjVCaGjztEfz5Cb8s4Hh49P4wTCjjLkbAeUeBx1One5Lv6YotzerLfE791XwkJgh8g
	 lCC6rA0Teq2ESDqNmrlwjx1MTpobtz7OLbfpOwSnX559i/gWHc1jGLxwibcQESUPWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349944;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8tCNrHMDnBgDkwVDmpoNGzHSVhC3BuEtGw6EWjJbsBY=;
	b=22XZrsUq1uyrKWJ4AFn4m1KDUxhLeRD+e2AoaE1P74Xtf+fZjemzcqj1zCtKtsWyIIVr
	 qqNry6Hrsd9SUPBClRz0j6lxKMJtgRntEQI3+63ifbYnf80gnGjq6RRmvVqUIeVC3rQtE
	 4yFrhFMj76G7vLNenWZE2Gbw9Gms9yymDfUDIyGxbjZ2lfzLxnoQZPpTc3am4dR7e3IOz
	 aeaVH/MbvuU7eDWqj1cO+QuqxqshVc1RWJpi5hMcVUhDsY2vHibCZeUmSCj5e0lYbCx9R
	 zZDKOlN+wzc3y7dgxF4KHkdYplfea1WDZRSDDCkSg2N5OPS0aKaBi65zrxlgQVK5JEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2Y3RiaH+;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8FF606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2Y3RiaH+
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id dQGJxqmTY4vCDdUp7xA89w; Tue, 15 Dec 2026 15:52:17 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dUp6x1bVZqJ31dUp6xUFxm; Tue, 15 Dec 2026 15:52:17 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b216231
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=dZbOZ2KzAAAA:8
 a=Pf5Cpos5WE443Lm38ysA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8tCNrHMDnBgDkwVDmpoNGzHSVhC3BuEtGw6EWjJbsBY=; b=2Y3RiaH+4gvWB3tD0Id81ndxyy
	MOPMYkhmU80Z/Np83iwyymbI7edFmJOvuvDWdrVEUW+1V6S/Ir/ZvC+/52NKVqGMq3mO3F+zTm3VV
	zZ9JjmEdQuL063ecj36rTfwcUmTvV9jhtuq7QYrTncN/2pMCtS3MybR9MwUnGYOlb9kE+5bdejg1F
	U0Eu0taBhO2MN1l6h4nCc8ikOP8TWRWg43hM0eOsz0SyaXpqSyLLTIROWJxVETUaMnTiSVp9jIeiK
	quA13/duIzBMmhfR8UDIAoM1Jyqp41c/TE/1zMTi2b7BBeaq8uQbra7Iic8wRzIaVzrsGckAdabw7
	1ekgOzNg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51762 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdUp5-00000000ReU-2ZL6;
	Tue, 15 Dec 2026 21:22:15 +0530
Date: Tue, 15 Dec 2026 07:52:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (adt7462) Handle TOCTOU in fan_show()
Message-ID: <2464d3a0-b859-4337-862e-4f5d129d1ccc@roeck-us.net>
References: <tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_A3757CA1B21FE693C44DA1C45FAE727CC805@qq.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdUp5-00000000ReU-2ZL6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51762
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEnMCNqz9whwdsBIbLRZC3F7NcsN3DRxBG7XVGOWtSB4eETBB6OD+m4XQWlbWcxBvqOwKWo+fLC8mF65N63zdpYIGtI504dxBCdIOO8yHbIoUvSY23fI
 fjv8LlzGFQUYFKEtJLUh/7ALzq2xi+GgTp3E1LRBYTyj+1wQKhgVYdkrc95TYcoB8z38k1J1DO2pBsfqKQ2hIu82BcfCEuCpww8FlV+lkm3GNmSkPa7VKLHe

On Tue, Dec 15, 2026 at 04:54:54PM +0800, Syh-Xiong wrote:
> fan_show() checks data->fan[attr->index] with FAN_DATA_VALID() and then
> reads it again in FAN_PERIOD_TO_RPM(). Since adt7462_update_device()
> releases data->lock before returning, a concurrent refresh can change
> the value in between. If it becomes 0 after the check, the division in
> FAN_PERIOD_TO_RPM() causes a divide error.
> 
> Copying the value into a plain local variable is not sufficient: the
> compiler may still reload data->fan[attr->index], and the unsynchronized
> accesses to data->fan[] and data->fan_enabled remain KCSAN data races.
> 
> Use READ_ONCE() in fan_show() to take a single snapshot of
> data->fan[attr->index] and use that snapshot for both validation and
> conversion. Mark the corresponding updates to data->fan[] and
> data->fan_enabled in adt7462_update_device() with WRITE_ONCE(), and use
> READ_ONCE() in fan_enabled() to match the readers. This prevents the
> compiler from reloading or tearing the shared values and addresses the
> data races.
> 
> Fixes: c0b4e3ab0c76 ("adt7462: new hwmon driver")
> 
[note: no empty line here next time]
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Applied.

Thanks,
Guenter

> ---
> Changes in v2:
>   - Use READ_ONCE()/WRITE_ONCE() to take a single snapshot and mark the
>     concurrent accesses instead of relying on a plain local copy.
> ---
> ---
>  drivers/hwmon/adt7462.c | 15 ++++++++-------
>  1 file changed, 8 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
> index 6b22b17b89ac..931468415b12 100644
> --- a/drivers/hwmon/adt7462.c
> +++ b/drivers/hwmon/adt7462.c
> @@ -694,11 +694,10 @@ static struct adt7462_data *adt7462_update_device(struct device *dev)
>  	}
>  
>  	for (i = 0; i < ADT7462_FAN_COUNT; i++)
> -		data->fan[i] = adt7462_read_word_data(client,
> -						ADT7462_REG_FAN(i));
> +		WRITE_ONCE(data->fan[i], adt7462_read_word_data(client, ADT7462_REG_FAN(i)));
>  
> -	data->fan_enabled = i2c_smbus_read_byte_data(client,
> -					ADT7462_REG_FAN_ENABLE);
> +	WRITE_ONCE(data->fan_enabled, i2c_smbus_read_byte_data(client,
> +					ADT7462_REG_FAN_ENABLE));
>  
>  	for (i = 0; i < ADT7462_PWM_COUNT; i++)
>  		data->pwm[i] = i2c_smbus_read_byte_data(client,
> @@ -988,7 +987,7 @@ static ssize_t alarm_show(struct device *dev,
>  
>  static int fan_enabled(struct adt7462_data *data, int fan)
>  {
> -	return data->fan_enabled & (1 << fan);
> +	return READ_ONCE(data->fan_enabled) & (1 << fan);
>  }
>  
>  static ssize_t fan_min_show(struct device *dev,
> @@ -1040,13 +1039,15 @@ static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
>  {
>  	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
>  	struct adt7462_data *data = adt7462_update_device(dev);
> +	u16 fan;
>  
> +	fan = READ_ONCE(data->fan[attr->index]);
>  	if (!fan_enabled(data, attr->index) ||
> -	    !FAN_DATA_VALID(data->fan[attr->index]))
> +	    !FAN_DATA_VALID(fan))
>  		return sprintf(buf, "0\n");
>  
>  	return sprintf(buf, "%d\n",
> -		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
> +		       FAN_PERIOD_TO_RPM(fan));
>  }
>  
>  static ssize_t force_pwm_max_show(struct device *dev,
