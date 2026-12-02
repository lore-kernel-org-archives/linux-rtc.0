Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254420;
	b=hccw+hGDML17jUvlpWj/uvSzbBbXMQQE51IVn3CigR1/FdcZrYlDL9hontx1KrqpyuV7
	 0at39sEsqyU9nfMo7BVjwO+8zEaw6RzcAUElC1QEAJZYFYUQPQXTOIb6l83Cj73hMdZzk
	 uYmtnlY0NNNDzxtUaPI+RGTcxupnURWi+LG/QkeankHjjjFWcPQeqtMyotHSLshOYNk9b
	 bn8h1kpq1Th0DfZlRYG7zgCmcN6sTXGTjFCwApozApPZ9gCfypVMInUwr+3eBmZR4VLlx
	 3NiGG1vgqkvtFoWDbQ/sA0i5AKsp5MIjhl37v59sFtLCmzP/WVQEaGHL0DL+VvNYsxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3Nz4yUkDDlqG2QvIC/OxY6inFPbe2kR1rA0yIXwWc6I=;
	b=TwNUCsxv3dD768A5gj9NC/O9fqMnfj4RRc1bNuJihN/nN9964b9ckqoU0R0G/VZAU4SO
	 /iP9X7uaS8jO0NOfLt9p5FetnjqfqwanSZN6Lt7LPf/dJ0VHv4AK3of+gbAIVbdxS+uvw
	 go2Te7lUrP/QFPA6B7HANCX8t0NI/6Gof2QdHyEDW1a/5C0En9m4FMn4WCuQRix61ZoH6
	 +wm5RFYbD8n6ffImA/yBTRWc/BzrbwK15zk+DXYlX0KZb63z50EcPXsERqaCnT+5KIg3B
	 ho52ceVyk5ALm2rd5633pZllXL6kKEd6nOJS1/UFUU5D9MEO8rMOH7J99kmjMD1BfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIIVXlk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C7F606A6AD;
	Wed,  2 Dec 2026 23:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIIVXlk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0304F1F00A26;
	Wed,  2 Dec 2026 23:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796254419;
	bh=3Nz4yUkDDlqG2QvIC/OxY6inFPbe2kR1rA0yIXwWc6I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TIIVXlk82BuxSKDyIuChAjvJR/7i0ueut3WQlFShFv5m3iULP1Tv5Rvfl6+l0JscL
	 kjIYv3i3Ut6oElVgb91prIydIOXCkEOVcplz4pucUesNUfQ9tsFxxEcpMcFgf4sQCC
	 4P62D9MZo4tBRbq/C7F186yLi4j+Fhd7H3roFo2Nt/40AIG8VZgeZzR34GKCFbFp4F
	 ZoZbp754lCkOjX40DLe3nHSw5t3GQkDWZmjF+6Q296FCuyZUjEmn8nw31Y+aT5dmqI
	 t39AHtG8x9P73OJPy7feDNe/54hdkYBxBijOvo3JGPwHjwpk08/yEuiQ3njuVy36gU
	 JExtGC3f64I4w==
Date: Wed, 2 Dec 2026 17:33:36 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org, 
	Raj Aryan <raryan@qti.qualcomm.com>
Subject: Re: [PATCH v2 1/2] soc: qcom: pmic_glink: Add RTC client support
Message-ID: <axCpIsH-ZPlcZHt4@zenbook>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>

On Tue, Nov 03, 2026 at 04:12:17AM +0530, Kamal Wadhwa wrote:
> On some Qualcomm targets like Hamoa and Glymur, PMIC RTC is only reachable over
> the GLINK interface,

The fact being described here isn't true, we can read the RTC just fine.

> so add a new RTC auxiliary device ("rtc-glink") to let the
> new RTC glink driver bind against it, mirroring the existing
> altmode/UCSI/power-supply clients.
> 
> Also add pmic_glink_client_unregister() so the RTC aux client can detach from the
> clients list before unregistering the RTC in order to avoid use-after-free issue
> in a scenario when an alarm IRQ is received during teardown.
> 

This wouldn't hurt to be a commit on its own.

> Enable the RTC client on Glymur and Hamoa/X1E80100 variants, as only those
> currently support this RTC client from the firmware side.
> 

This paragraph looks clumsy, if you make the premise clearer above the
thing you're trying to say here will be obvious to the reader.

> Assisted-by: Claude:claude-sonnet-5

Since July this was supposed to be Assisted-by: LLM and since October
this line should be dropped entirely.

> Signed-off-by: Raj Aryan <raryan@qti.qualcomm.com>

That means Raj should be author/From - but you are, so the S-o-b chain
is broken.

> Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/pmic_glink.c       | 43 ++++++++++++++++++++++++++++++++++++-
>  include/linux/soc/qcom/pmic_glink.h |  1 +
>  2 files changed, 43 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
> index 84fd0c82c0c4..8af6f4a65e61 100644
> --- a/drivers/soc/qcom/pmic_glink.c
> +++ b/drivers/soc/qcom/pmic_glink.c
> @@ -21,6 +21,7 @@ enum {
>  	PMIC_GLINK_CLIENT_BATT = 0,
>  	PMIC_GLINK_CLIENT_ALTMODE,
>  	PMIC_GLINK_CLIENT_UCSI,
> +	PMIC_GLINK_CLIENT_RTC,
>  };
>  
>  struct pmic_glink_data {
> @@ -40,6 +41,7 @@ struct pmic_glink {
>  	struct auxiliary_device altmode_aux;
>  	struct auxiliary_device ps_aux;
>  	struct auxiliary_device ucsi_aux;
> +	struct auxiliary_device rtc_aux;

The order here has no technical relevance and the other entires are
sorted alphabetically, please do the same.

Regards,
Bjorn

>  
>  	/* serializing client_state and pdr_state updates */
>  	struct mutex state_lock;
> @@ -118,6 +120,17 @@ void pmic_glink_client_register(struct pmic_glink_client *client)
>  }
>  EXPORT_SYMBOL_GPL(pmic_glink_client_register);
>  
> +void pmic_glink_client_unregister(struct pmic_glink_client *client)
> +{
> +	struct pmic_glink *pg = client->pg;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&pg->client_lock, flags);
> +	list_del_init(&client->node);
> +	spin_unlock_irqrestore(&pg->client_lock, flags);
> +}
> +EXPORT_SYMBOL_GPL(pmic_glink_client_unregister);
> +
>  int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
>  {
>  	struct pmic_glink *pg = client->pg;
> @@ -342,6 +355,12 @@ static int pmic_glink_probe(struct platform_device *pdev)
>  			goto out_release_altmode_aux;
>  	}
>  
> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC)) {
> +		ret = pmic_glink_add_aux_device(pg, &pg->rtc_aux, "rtc-glink");
> +		if (ret)
> +			goto out_release_ps_aux;
> +	}
> +
>  	if (pg->data->charger_pdr_service_name && pg->data->charger_pdr_service_path) {
>  		service = pdr_add_lookup(pg->pdr, pg->data->charger_pdr_service_name,
>  					 pg->data->charger_pdr_service_path);
> @@ -359,6 +378,9 @@ static int pmic_glink_probe(struct platform_device *pdev)
>  	return 0;
>  
>  out_release_aux_devices:
> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC))
> +		pmic_glink_del_aux_device(pg, &pg->rtc_aux);
> +out_release_ps_aux:
>  	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_BATT))
>  		pmic_glink_del_aux_device(pg, &pg->ps_aux);
>  out_release_altmode_aux:
> @@ -385,11 +407,20 @@ static void pmic_glink_remove(struct platform_device *pdev)
>  		pmic_glink_del_aux_device(pg, &pg->altmode_aux);
>  	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_UCSI))
>  		pmic_glink_del_aux_device(pg, &pg->ucsi_aux);
> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC))
> +		pmic_glink_del_aux_device(pg, &pg->rtc_aux);
>  
>  	guard(mutex)(&__pmic_glink_lock);
>  	__pmic_glink = NULL;
>  }
>  
> +static const struct pmic_glink_data pmic_glink_glymur_data = {
> +	.client_mask = BIT(PMIC_GLINK_CLIENT_BATT) |
> +		       BIT(PMIC_GLINK_CLIENT_ALTMODE) |
> +		       BIT(PMIC_GLINK_CLIENT_UCSI) |
> +		       BIT(PMIC_GLINK_CLIENT_RTC),
> +};
> +
>  static const struct pmic_glink_data pmic_glink_adsp_data = {
>  	.client_mask = BIT(PMIC_GLINK_CLIENT_BATT) |
>  		       BIT(PMIC_GLINK_CLIENT_ALTMODE) |
> @@ -404,10 +435,20 @@ static const struct pmic_glink_data pmic_glink_soccp_data = {
>  		       BIT(PMIC_GLINK_CLIENT_UCSI),
>  };
>  
> +static const struct pmic_glink_data pmic_glink_x1e80100_data = {
> +	.client_mask = BIT(PMIC_GLINK_CLIENT_BATT) |
> +		       BIT(PMIC_GLINK_CLIENT_ALTMODE) |
> +		       BIT(PMIC_GLINK_CLIENT_UCSI) |
> +		       BIT(PMIC_GLINK_CLIENT_RTC),
> +	.charger_pdr_service_name = "tms/servreg",
> +	.charger_pdr_service_path = "msm/adsp/charger_pd",
> +};
> +
>  static const struct of_device_id pmic_glink_of_match[] = {
> -	{ .compatible = "qcom,glymur-pmic-glink", .data = &pmic_glink_soccp_data },
> +	{ .compatible = "qcom,glymur-pmic-glink", .data = &pmic_glink_glymur_data },
>  	{ .compatible = "qcom,kaanapali-pmic-glink", .data = &pmic_glink_soccp_data },
>  	{ .compatible = "qcom,pmic-glink", .data = &pmic_glink_adsp_data },
> +	{ .compatible = "qcom,x1e80100-pmic-glink", .data = &pmic_glink_x1e80100_data },
>  	{}
>  };
>  MODULE_DEVICE_TABLE(of, pmic_glink_of_match);
> diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
> index 7cddf1027752..c78dc7a8c99e 100644
> --- a/include/linux/soc/qcom/pmic_glink.h
> +++ b/include/linux/soc/qcom/pmic_glink.h
> @@ -29,5 +29,6 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
>  						       void (*pdr)(void *, int),
>  						       void *priv);
>  void pmic_glink_client_register(struct pmic_glink_client *client);
> +void pmic_glink_client_unregister(struct pmic_glink_client *client);
>  
>  #endif
> 
> -- 
> 2.43.0
> 
